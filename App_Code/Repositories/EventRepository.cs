using System.Collections.Generic;
using System.Configuration;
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
                "SELECT Id, Title, Location, StartTime, Capacity FROM Events " +
                "WHERE StartTime >= GETDATE() ORDER BY StartTime", con))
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
                            Capacity = r.GetInt32(4)
                        });
                    }
                }
            }
            return list;
        }

        public bool AddRegistration(int eventId, string name, string email)
        {
            const string sql =
                "INSERT INTO Registrations (EventId, FullName, Email) " +
                "SELECT e.Id, @Name, @Email FROM Events e WITH (UPDLOCK, HOLDLOCK) " +
                "WHERE e.Id = @EventId AND e.StartTime >= GETDATE() " +
                "AND (SELECT COUNT(*) FROM Registrations r WHERE r.EventId = e.Id) < e.Capacity";
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@EventId", eventId);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Email", email);
                con.Open();
                return cmd.ExecuteNonQuery() == 1;
            }
        }
    }
}
