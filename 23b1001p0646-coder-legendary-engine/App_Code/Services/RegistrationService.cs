using System;
using System.Collections.Generic;
using System.Net.Mail;
using EventHub.Models;
using EventHub.Repositories;

namespace EventHub.Services
{
    public class RegistrationService
    {
        private readonly RegistrationRepository repository = new RegistrationRepository();

        public void Register(Registration registration)
        {
            if (registration == null)
            {
                throw new ArgumentNullException("registration");
            }

            registration.FullName = (registration.FullName ?? string.Empty).Trim();
            registration.Email = (registration.Email ?? string.Empty).Trim().ToLowerInvariant();
            if (registration.EventId <= 0 || registration.AttendeeId <= 0
                || registration.FullName.Length == 0 || registration.FullName.Length > 150)
            {
                throw new ArgumentException("Vui lòng nhập họ tên hợp lệ.");
            }

            if (registration.Email.Length > 254)
            {
                throw new ArgumentException("Email không hợp lệ.");
            }

            try
            {
                var address = new MailAddress(registration.Email);
                if (address.Address != registration.Email)
                {
                    throw new ArgumentException("Email không hợp lệ.");
                }
            }
            catch (FormatException exception)
            {
                throw new ArgumentException("Email không hợp lệ.", exception);
            }

            repository.Create(registration);
        }

        public IList<Registration> GetByEvent(int eventId)
        {
            if (eventId <= 0)
            {
                throw new ArgumentOutOfRangeException("eventId");
            }

            return repository.GetByEvent(eventId);
        }

        public bool Delete(int registrationId, int eventId)
        {
            return registrationId > 0 && eventId > 0 && repository.Delete(registrationId, eventId);
        }
    }
}
