using System;
using System.Security.Cryptography;

namespace EventHub.Services
{
    internal static class PasswordHasher
    {
        private const int SaltSize = 16;
        private const int HashSize = 32;
        private const int Iterations = 120000;

        public static string CreateHash(string password, out string saltText)
        {
            var salt = new byte[SaltSize];
            using (var generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(salt);
            }

            saltText = Convert.ToBase64String(salt);
            return Hash(password, salt);
        }

        public static bool Verify(string password, string saltText, string expectedHash)
        {
            var actual = Convert.FromBase64String(Hash(password, Convert.FromBase64String(saltText)));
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

        private static string Hash(string password, byte[] salt)
        {
            using (var algorithm = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
            {
                return Convert.ToBase64String(algorithm.GetBytes(HashSize));
            }
        }
    }
}
