using System;
using EventHub.Models;
using EventHub.Repositories;

namespace EventHub.Services
{
    public class UserService
    {
        private readonly UserRepository _repo = new UserRepository();

        public UserAccount GetById(int id)
        {
            return _repo.GetById(id);
        }

        public UserAccount Authenticate(string code, string password)
        {
            code = (code ?? "").Trim();
            password = password ?? "";
            if (code == "" || code.Length > 20 || password == "")
                return null;

            UserAccount user = _repo.GetByCode(code);
            if (user == null || !user.IsActive ||
                !PasswordHasher.Verify(password, user.PasswordSalt, user.PasswordHash))
                return null;
            return user;
        }

        public int Register(string code, string name, string department, string email, string password)
        {
            UserAccount user = BuildUser(code, name, department, email, "Member");
            SetPassword(user, password, true);
            return _repo.Create(user);
        }

        public bool Save(UserAccount user, string password)
        {
            int id = user.Id;
            user = BuildUser(user.Code, user.Name, user.Department, user.Email, user.Role);
            user.Id = id;
            bool changePassword = !String.IsNullOrEmpty(password);
            if (user.Id == 0)
            {
                SetPassword(user, password, true);
                _repo.Create(user);
                return true;
            }
            if (changePassword)
                SetPassword(user, password, false);
            return _repo.Update(user, changePassword);
        }

        private static UserAccount BuildUser(string code, string name, string department, string email, string role)
        {
            code = (code ?? "").Trim();
            name = (name ?? "").Trim();
            department = (department ?? "").Trim();
            email = (email ?? "").Trim().ToLowerInvariant();
            role = (role ?? "").Trim();
            if (code == "" || code.Length > 20 || name == "" || name.Length > 100 ||
                department == "" || department.Length > 100 || email.Length > 150 ||
                email.IndexOf('@') <= 0 || !email.Contains(".") ||
                (role != "Admin" && role != "Member"))
                throw new ArgumentException("Thông tin người dùng chưa hợp lệ.");

            return new UserAccount
            {
                Code = code,
                Name = name,
                Department = department,
                Email = email,
                Role = role
            };
        }

        private static void SetPassword(UserAccount user, string password, bool required)
        {
            if (String.IsNullOrEmpty(password))
            {
                if (required)
                    throw new ArgumentException("Mật khẩu phải có ít nhất 6 ký tự.");
                return;
            }
            if (password.Length < 6)
                throw new ArgumentException("Mật khẩu phải có ít nhất 6 ký tự.");

            user.PasswordSalt = PasswordHasher.CreateSalt();
            user.PasswordHash = PasswordHasher.Hash(password, user.PasswordSalt);
        }
    }
}
