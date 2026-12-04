using System;
using System.Net.Mail;
using EventHub.Models;
using EventHub.Repositories;

namespace EventHub.Services
{
    public class AttendeeService
    {
        private readonly AttendeeRepository repository = new AttendeeRepository();

        public void CreateAccount(string fullName, string email, string password)
        {
            fullName = (fullName ?? string.Empty).Trim();
            email = (email ?? string.Empty).Trim().ToLowerInvariant();
            if (fullName.Length == 0 || fullName.Length > 150)
            {
                throw new ArgumentException("Vui lòng nhập họ tên hợp lệ.");
            }

            ValidateEmail(email);
            ValidatePassword(password);
            string salt;
            var hash = PasswordHasher.CreateHash(password, out salt);
            repository.Create(fullName, email, salt, hash);
        }

        public Attendee Authenticate(string email, string password)
        {
            email = (email ?? string.Empty).Trim().ToLowerInvariant();
            if (email.Length == 0 || string.IsNullOrEmpty(password))
            {
                return null;
            }

            string salt;
            string hash;
            var attendee = repository.GetByEmail(email, out salt, out hash);
            return attendee != null && PasswordHasher.Verify(password, salt, hash)
                ? attendee
                : null;
        }

        public Attendee GetByEmail(string email)
        {
            string salt;
            string hash;
            return repository.GetByEmail((email ?? string.Empty).Trim().ToLowerInvariant(), out salt, out hash);
        }

        public System.Collections.Generic.IList<Registration> GetRegistrations(int attendeeId)
        {
            if (attendeeId <= 0)
            {
                throw new ArgumentOutOfRangeException("attendeeId");
            }

            return repository.GetRegistrations(attendeeId);
        }

        public System.Collections.Generic.IList<Registration> GetRegistrationsForEmail(string email)
        {
            var attendee = GetByEmail(email);
            return attendee == null
                ? new System.Collections.Generic.List<Registration>()
                : GetRegistrations(attendee.AttendeeId);
        }

        private static void ValidateEmail(string email)
        {
            if (email.Length > 254)
            {
                throw new ArgumentException("Email không hợp lệ.");
            }

            try
            {
                var address = new MailAddress(email);
                if (address.Address != email)
                {
                    throw new ArgumentException("Email không hợp lệ.");
                }
            }
            catch (FormatException exception)
            {
                throw new ArgumentException("Email không hợp lệ.", exception);
            }
        }

        private static void ValidatePassword(string password)
        {
            if (string.IsNullOrWhiteSpace(password) || password.Length < 12)
            {
                throw new ArgumentException("Mật khẩu cần ít nhất 12 ký tự.");
            }
        }
    }
}
