using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using EventHub.Models;

namespace EventHub.Repositories
{
    public class UserRepository
    {
        private readonly string _cs =
            ConfigurationManager.ConnectionStrings["EventHubDb"].ConnectionString;

        public UserAccount GetByCode(string code)
        {
            const string sql =
                "SELECT Id, Code, Name, Department, Email, Role, IsActive, PasswordHash, PasswordSalt " +
                "FROM dbo.Users WHERE Code = @Code";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Code", SqlDbType.NVarChar, 20).Value = code;
                con.Open();
                using (var reader = cmd.ExecuteReader())
                    return reader.Read() ? ReadUser(reader, true) : null;
            }
        }

        public UserAccount GetById(int id)
        {
            const string sql =
                "SELECT Id, Code, Name, Department, Email, Role, IsActive " +
                "FROM dbo.Users WHERE Id = @Id";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                con.Open();
                using (var reader = cmd.ExecuteReader())
                    return reader.Read() ? ReadUser(reader, false) : null;
            }
        }

        public List<UserAccount> GetAll()
        {
            var users = new List<UserAccount>();
            const string sql =
                "SELECT Id, Code, Name, Department, Email, Role, IsActive " +
                "FROM dbo.Users ORDER BY Code";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                using (var reader = cmd.ExecuteReader())
                    while (reader.Read())
                        users.Add(ReadUser(reader, false));
            }
            return users;
        }

        public int Create(UserAccount user)
        {
            const string sql =
                "INSERT INTO dbo.Users (Code, Name, Department, Email, PasswordHash, PasswordSalt, Role) " +
                "VALUES (@Code, @Name, @Department, @Email, @PasswordHash, @PasswordSalt, @Role); " +
                "SELECT CAST(SCOPE_IDENTITY() AS INT);";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                AddUserParameters(cmd, user);
                cmd.Parameters.Add("@PasswordHash", SqlDbType.VarBinary, 32).Value = user.PasswordHash;
                cmd.Parameters.Add("@PasswordSalt", SqlDbType.VarBinary, 16).Value = user.PasswordSalt;
                con.Open();
                return (int)cmd.ExecuteScalar();
            }
        }

        public bool Update(UserAccount user, bool changePassword)
        {
            string sql = changePassword
                ? "UPDATE dbo.Users SET Code=@Code, Name=@Name, Department=@Department, Email=@Email, " +
                  "Role=@Role, PasswordHash=@PasswordHash, PasswordSalt=@PasswordSalt WHERE Id=@Id " +
                  "AND NOT (Role=N'Admin' AND IsActive=1 AND @Role<>N'Admin' " +
                  "AND (SELECT COUNT(*) FROM dbo.Users WHERE Role=N'Admin' AND IsActive=1) <= 1)"
                : "UPDATE dbo.Users SET Code=@Code, Name=@Name, Department=@Department, Email=@Email, " +
                  "Role=@Role WHERE Id=@Id " +
                  "AND NOT (Role=N'Admin' AND IsActive=1 AND @Role<>N'Admin' " +
                  "AND (SELECT COUNT(*) FROM dbo.Users WHERE Role=N'Admin' AND IsActive=1) <= 1)";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                AddUserParameters(cmd, user);
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = user.Id;
                if (changePassword)
                {
                    cmd.Parameters.Add("@PasswordHash", SqlDbType.VarBinary, 32).Value = user.PasswordHash;
                    cmd.Parameters.Add("@PasswordSalt", SqlDbType.VarBinary, 16).Value = user.PasswordSalt;
                }
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }

        public bool Delete(int id)
        {
            const string sql =
                "DELETE FROM dbo.Users WHERE Id=@Id " +
                "AND NOT (Role=N'Admin' AND IsActive=1 " +
                "AND (SELECT COUNT(*) FROM dbo.Users WHERE Role=N'Admin' AND IsActive=1) <= 1)";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }

        public bool SetActive(int id, bool isActive)
        {
            const string sql =
                "UPDATE dbo.Users SET IsActive=@IsActive WHERE Id=@Id " +
                "AND NOT (Role=N'Admin' AND IsActive=1 AND @IsActive=0 " +
                "AND (SELECT COUNT(*) FROM dbo.Users WHERE Role=N'Admin' AND IsActive=1) <= 1)";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                cmd.Parameters.Add("@IsActive", SqlDbType.Bit).Value = isActive;
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }

        private static void AddUserParameters(SqlCommand cmd, UserAccount user)
        {
            cmd.Parameters.Add("@Code", SqlDbType.NVarChar, 20).Value = user.Code;
            cmd.Parameters.Add("@Name", SqlDbType.NVarChar, 100).Value = user.Name;
            cmd.Parameters.Add("@Department", SqlDbType.NVarChar, 100).Value = user.Department;
            cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 150).Value = user.Email;
            cmd.Parameters.Add("@Role", SqlDbType.NVarChar, 20).Value = user.Role;
        }

        private static UserAccount ReadUser(SqlDataReader reader, bool includePassword)
        {
            var user = new UserAccount
            {
                Id = reader.GetInt32(0),
                Code = reader.GetString(1),
                Name = reader.GetString(2),
                Department = reader.GetString(3),
                Email = reader.GetString(4),
                Role = reader.GetString(5),
                IsActive = reader.GetBoolean(6)
            };
            if (includePassword)
            {
                user.PasswordHash = (byte[])reader[7];
                user.PasswordSalt = (byte[])reader[8];
            }
            return user;
        }
    }
}
