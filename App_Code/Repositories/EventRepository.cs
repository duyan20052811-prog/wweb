using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using EventHub.Models;

namespace EventHub.Repositories
{
    public class EventRepository
    {
        private readonly string _cs =
            ConfigurationManager.ConnectionStrings["EventHubDb"].ConnectionString;

        public List<EventItem> GetUpcoming()
        {
            var list = new List<EventItem>();
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(
                "SELECT e.Id, e.Title, e.Location, e.StartTime, e.Capacity, e.Description, " +
                "(SELECT COUNT(*) FROM dbo.Registrations r WHERE r.EventId=e.Id) " +
                "FROM dbo.Events e WHERE e.StartTime >= GETDATE() ORDER BY e.StartTime", con))
            {
                con.Open();
                using (var r = cmd.ExecuteReader())
                {
                    while (r.Read())
                    {
                        list.Add(new EventItem
                        {
                            Id = r.GetInt32(0),
                            Title = r.GetString(1),
                            Location = r.GetString(2),
                            StartTime = r.GetDateTime(3),
                            Capacity = r.GetInt32(4),
                            Description = r.GetString(5),
                            Registered = r.GetInt32(6)
                        });
                    }
                }
            }
            return list;
        }

        public List<EventItem> GetAll()
        {
            var list = new List<EventItem>();
            const string sql =
                "SELECT e.Id, e.Title, e.Location, e.StartTime, e.Capacity, e.Description, " +
                "(SELECT COUNT(*) FROM dbo.Registrations r WHERE r.EventId=e.Id) " +
                "FROM dbo.Events e " +
                "ORDER BY e.StartTime DESC";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                using (var r = cmd.ExecuteReader())
                    while (r.Read())
                        list.Add(new EventItem
                        {
                            Id = r.GetInt32(0),
                            Title = r.GetString(1),
                            Location = r.GetString(2),
                            StartTime = r.GetDateTime(3),
                            Capacity = r.GetInt32(4),
                            Description = r.GetString(5),
                            Registered = r.GetInt32(6)
                        });
            }
            return list;
        }

        public EventItem GetById(int id)
        {
            const string sql =
                "SELECT Id, Title, Location, StartTime, Capacity, Description " +
                "FROM dbo.Events WHERE Id=@Id";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                con.Open();
                using (var r = cmd.ExecuteReader())
                    return r.Read() ? new EventItem
                    {
                        Id = r.GetInt32(0),
                        Title = r.GetString(1),
                        Location = r.GetString(2),
                        StartTime = r.GetDateTime(3),
                        Capacity = r.GetInt32(4),
                        Description = r.GetString(5)
                    } : null;
            }
        }

        public bool Save(EventItem item)
        {
            string sql = item.Id == 0
                ? "INSERT INTO dbo.Events (Title, Location, StartTime, Capacity, Description) " +
                  "VALUES (@Title, @Location, @StartTime, @Capacity, @Description)"
                : "UPDATE dbo.Events SET Title=@Title, Location=@Location, StartTime=@StartTime, " +
                  "Capacity=@Capacity, Description=@Description WHERE Id=@Id " +
                  "AND @Capacity >= (SELECT COUNT(*) FROM dbo.Registrations WHERE EventId=@Id)";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                AddEventParameters(cmd, item);
                if (item.Id != 0)
                    cmd.Parameters.Add("@Id", SqlDbType.Int).Value = item.Id;
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }

        public bool Delete(int id)
        {
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand("DELETE FROM dbo.Events WHERE Id=@Id", con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }

        public List<RegistrationItem> GetRegistrations()
        {
            return GetRegistrations(null);
        }

        public List<RegistrationItem> GetRegistrations(int? eventId)
        {
            var list = new List<RegistrationItem>();
            string sql =
                "SELECT r.Id, r.EventId, COALESCE(u.Code, N''), r.FullName, " +
                "COALESCE(u.Department, N''), r.Email, COALESCE(a.IsPresent, 0) " +
                "FROM dbo.Registrations r LEFT JOIN dbo.Users u ON u.Id=r.UserId " +
                "LEFT JOIN dbo.Attendance a ON a.RegistrationId=r.Id ";
            if (eventId.HasValue)
                sql += "WHERE r.EventId=@EventId ";
            sql += "ORDER BY r.FullName";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                if (eventId.HasValue)
                    cmd.Parameters.Add("@EventId", SqlDbType.Int).Value = eventId.Value;
                con.Open();
                using (var r = cmd.ExecuteReader())
                    while (r.Read())
                        list.Add(new RegistrationItem
                        {
                            Id = r.GetInt32(0),
                            EventId = r.GetInt32(1),
                            Code = r.GetString(2),
                            FullName = r.GetString(3),
                            Department = r.GetString(4),
                            Email = r.GetString(5),
                            IsPresent = Convert.ToInt32(r[6]) != 0
                        });
            }
            return list;
        }

        public List<EventItem> GetForUser(int userId)
        {
            var list = new List<EventItem>();
            const string sql =
                "SELECT r.Id, e.Id, e.Title, e.Location, e.StartTime, e.Capacity, e.Description " +
                "FROM dbo.Registrations r INNER JOIN dbo.Events e ON e.Id=r.EventId " +
                "WHERE r.UserId=@UserId ORDER BY e.StartTime DESC";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                con.Open();
                using (var r = cmd.ExecuteReader())
                    while (r.Read())
                        list.Add(new EventItem
                        {
                            RegistrationId = r.GetInt32(0),
                            Id = r.GetInt32(1),
                            Title = r.GetString(2),
                            Location = r.GetString(3),
                            StartTime = r.GetDateTime(4),
                            Capacity = r.GetInt32(5),
                            Description = r.GetString(6)
                        });
            }
            return list;
        }

        public bool CancelRegistration(int registrationId, int userId)
        {
            const string sql = "DELETE FROM dbo.Registrations WHERE Id=@Id AND UserId=@UserId";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = registrationId;
                cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }

        public bool AddRegistration(int eventId, string name, string email, int? userId)
        {
            const string sql =
                "INSERT INTO dbo.Registrations (EventId, UserId, FullName, Email) " +
                "SELECT e.Id, @UserId, @Name, @Email FROM dbo.Events e WITH (UPDLOCK, HOLDLOCK) " +
                "WHERE e.Id = @EventId AND e.StartTime >= GETDATE() " +
                "AND (SELECT COUNT(*) FROM Registrations r WHERE r.EventId = e.Id) < e.Capacity";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@EventId", SqlDbType.Int).Value = eventId;
                cmd.Parameters.Add("@UserId", SqlDbType.Int).Value =
                    userId.HasValue ? (object)userId.Value : DBNull.Value;
                cmd.Parameters.Add("@Name", SqlDbType.NVarChar, 100).Value = name;
                cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 150).Value = email;
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }

        private static void AddEventParameters(SqlCommand cmd, EventItem item)
        {
            cmd.Parameters.Add("@Title", SqlDbType.NVarChar, 200).Value = item.Title;
            cmd.Parameters.Add("@Location", SqlDbType.NVarChar, 200).Value = item.Location;
            cmd.Parameters.Add("@StartTime", SqlDbType.DateTime).Value = item.StartTime;
            cmd.Parameters.Add("@Capacity", SqlDbType.Int).Value = item.Capacity;
            cmd.Parameters.Add("@Description", SqlDbType.NVarChar, -1).Value = item.Description ?? "";
        }
    }
}