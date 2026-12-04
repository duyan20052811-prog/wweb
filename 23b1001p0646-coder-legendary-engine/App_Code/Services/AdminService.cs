using System;
using EventHub.Repositories;

namespace EventHub.Services
{
    public class AdminService
    {
        private readonly AdminRepository repository = new AdminRepository();

        public bool Exists()
        {
            return repository.Exists();
        }

        public void CreateFirst(string username, string password)
        {
            username = (username ?? string.Empty).Trim();
            if (username.Length < 3 || username.Length > 100)
            {
                throw new ArgumentException("Tên đăng nhập cần từ 3 đến 100 ký tự.");
            }

            if (string.IsNullOrWhiteSpace(password) || password.Length < 12)
            {
                throw new ArgumentException("Mật khẩu quản trị cần ít nhất 12 ký tự.");
            }

            string salt;
            var hash = PasswordHasher.CreateHash(password, out salt);
            repository.CreateFirst(username, salt, hash);
        }

        public bool Authenticate(string username, string password)
        {
            username = (username ?? string.Empty).Trim();
            if (username.Length == 0 || string.IsNullOrEmpty(password))
            {
                return false;
            }

            string saltText;
            string expectedHash;
            if (!repository.Verify(username, out saltText, out expectedHash))
            {
                return false;
            }

            return PasswordHasher.Verify(password, saltText, expectedHash);
        }
    }
}
