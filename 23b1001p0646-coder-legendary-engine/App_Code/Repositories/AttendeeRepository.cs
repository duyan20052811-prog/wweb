using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using EventHub.Infrastructure;
using EventHub.Models;

namespace EventHub.Repositories
{
    public class AttendeeRepository
    {
        public int Create(string fullName, string email, string salt, string hash)
        {
            const string sql = @"INSERT INTO dbo.Attendees (FullName, Email, PasswordSalt, PasswordHash)
                                 VALUES (@FullName, @Email, @PasswordSalt, @PasswordHash);
                                 SELECT CAST(SCOPE_IDENTITY() AS INT);";
            try
            {
                using (var connection = Db.CreateConnection())
                using (var command = new SqlCommand(sql, connection))
                {
                    command.Parameters.Add("@FullName", SqlDbType.NVarChar, 150).Value = fullName;
                    command.Parameters.Add("@Email", SqlDbType.NVarChar, 254).Value = email;
                    command.Parameters.Add("@PasswordSalt", SqlDbType.VarChar, 64).Value = salt;
                    command.Parameters.Add("@PasswordHash", SqlDbType.VarChar, 128).Value = hash;
                    connection.Open();
                    return (int)command.ExecuteScalar();
                }
            }
            catch (SqlException exception)
            {
                if (exception.Number == 2601 || exception.Number == 2627)
                {
                    throw new InvalidOperationException("Email này đã có tài khoản. Hãy đăng nhập để tiếp tục.", exception);
                }

                throw;
            }
        }

        public Attendee GetByEmail(string email, out string salt, out string hash)
        {
            const string sql = @"SELECT AttendeeId, FullName, Email, PasswordSalt, PasswordHash
                                 FROM dbo.Attendees WHERE Email = @Email;";
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@Email", SqlDbType.NVarChar, 254).Value = email;
                connection.Open();
                using (var reader = command.ExecuteReader(CommandBehavior.SingleRow))
                {
                    if (!reader.Read())
                    {
                        salt = null;
                        hash = null;
                        return null;
                    }

                    salt = reader.GetString(3);
                    hash = reader.GetString(4);
                    return new Attendee
                    {
                        AttendeeId = reader.GetInt32(0),
                        FullName = reader.GetString(1),
                        Email = reader.GetString(2)
                    };
                }
            }
        }

        public IList<Registration> GetRegistrations(int attendeeId)
        {
            const string sql = @"SELECT r.RegistrationId, r.EventId, r.AttendeeId, r.FullName, r.Email,
                                        r.CreatedAt, e.Title, e.Location, e.StartAt
                                 FROM dbo.Registrations AS r
                                 INNER JOIN dbo.Events AS e ON e.EventId = r.EventId
                                 WHERE r.AttendeeId = @AttendeeId
                                 ORDER BY e.StartAt DESC;";
            var registrations = new List<Registration>();
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@AttendeeId", SqlDbType.Int).Value = attendeeId;
                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        registrations.Add(new Registration
                        {
                            RegistrationId = reader.GetInt32(0),
                            EventId = reader.GetInt32(1),
                            AttendeeId = reader.GetInt32(2),
                            FullName = reader.GetString(3),
                            Email = reader.GetString(4),
                            CreatedAt = reader.GetDateTime(5),
                            EventTitle = reader.GetString(6),
                            EventLocation = reader.GetString(7),
                            EventStartAt = reader.GetDateTime(8)
                        });
                    }
                }
            }

            return registrations;
        }
    }
}
