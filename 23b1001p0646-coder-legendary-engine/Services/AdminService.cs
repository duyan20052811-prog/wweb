using System;
using System.Security.Cryptography;
using EventPortal.Repositories;

namespace EventPortal.Services
{
    public class AdminService
    {
        private const int SaltSize = 16;
        private const int HashSize = 32;
        private const int Iterations = 120000;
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

            var salt = new byte[SaltSize];
            using (var generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(salt);
            }

            repository.CreateFirst(username, Convert.ToBase64String(salt), HashPassword(password, salt));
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

            var actual = Convert.FromBase64String(HashPassword(password, Convert.FromBase64String(saltText)));
            var expected = Convert.FromBase64String(expectedHash);
            if (actual.Length != expected.Length)
            {
                return false;
            }

            var difference = 0;
            for (var index = 0; index < actual.Length; index++)
            {
                difference |= actual[index] ^ expected[index];
            }

            return difference == 0;
        }

        private static string HashPassword(string password, byte[] salt)
        {
            using (var algorithm = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
            {
                return Convert.ToBase64String(algorithm.GetBytes(HashSize));
            }
        }
    }
}
