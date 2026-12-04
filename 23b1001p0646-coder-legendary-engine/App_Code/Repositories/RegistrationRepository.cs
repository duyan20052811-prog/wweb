using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using EventHub.Infrastructure;
using EventHub.Models;

namespace EventHub.Repositories
{
    public class RegistrationRepository
    {
        public void Create(Registration registration)
        {
            const string sql = @"INSERT INTO dbo.Registrations (EventId, AttendeeId, FullName, Email)
                                 SELECT e.EventId, a.AttendeeId, a.FullName, a.Email
                                 FROM dbo.Events AS e
                                 INNER JOIN dbo.Attendees AS a ON a.AttendeeId = @AttendeeId
                                 WHERE e.EventId = @EventId AND e.IsPublished = 1 AND e.EndAt >= GETDATE();";
            try
            {
                using (var connection = Db.CreateConnection())
                using (var command = new SqlCommand(sql, connection))
                {
                    AddRegistrationParameters(command, registration);
                    connection.Open();
                    if (command.ExecuteNonQuery() == 0)
                    {
                        throw new InvalidOperationException("Sự kiện không còn mở đăng ký.");
                    }
                }
            }
            catch (SqlException exception)
            {
                if (exception.Number == 2601 || exception.Number == 2627)
                {
                    throw new InvalidOperationException("Tài khoản này đã đăng ký sự kiện.", exception);
                }

                throw;
            }
        }

        public IList<Registration> GetByEvent(int eventId)
        {
            const string sql = @"SELECT RegistrationId, EventId, AttendeeId, FullName, Email, CreatedAt
                                 FROM dbo.Registrations
                                 WHERE EventId = @EventId
                                 ORDER BY CreatedAt DESC;";
            var registrations = new List<Registration>();
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@EventId", SqlDbType.Int).Value = eventId;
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
                            CreatedAt = reader.GetDateTime(5)
                        });
                    }
                }
            }

            return registrations;
        }

        public bool Delete(int registrationId, int eventId)
        {
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(
                "DELETE FROM dbo.Registrations WHERE RegistrationId = @RegistrationId AND EventId = @EventId;", connection))
            {
                command.Parameters.Add("@RegistrationId", SqlDbType.Int).Value = registrationId;
                command.Parameters.Add("@EventId", SqlDbType.Int).Value = eventId;
                connection.Open();
                return command.ExecuteNonQuery() > 0;
            }
        }

        private static void AddRegistrationParameters(SqlCommand command, Registration registration)
        {
            command.Parameters.Add("@EventId", SqlDbType.Int).Value = registration.EventId;
            command.Parameters.Add("@AttendeeId", SqlDbType.Int).Value = registration.AttendeeId;
        }
    }
}
