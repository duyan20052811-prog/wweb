using System;
using System.Security.Cryptography;

namespace EventHub.Services
{
    public static class PasswordHasher
    {
        private const int Iterations = 120000;
        private const int SaltSize = 16;
        private const int HashSize = 32;

        public static byte[] CreateSalt()
        {
            var salt = new byte[SaltSize];
            using (var random = RandomNumberGenerator.Create())
                random.GetBytes(salt);
            return salt;
        }

        public static byte[] Hash(string password, byte[] salt)
        {
            using (var derive = new Rfc2898DeriveBytes(
                password, salt, Iterations, HashAlgorithmName.SHA256))
                return derive.GetBytes(HashSize);
        }

        public static bool Verify(string password, byte[] salt, byte[] expectedHash)
        {
            if (salt == null || expectedHash == null || expectedHash.Length != HashSize)
                return false;

            byte[] actualHash = Hash(password, salt);
            int difference = 0;
            for (int i = 0; i < actualHash.Length; i++)
                difference |= actualHash[i] ^ expectedHash[i];
            return difference == 0;
        }
    }
}
