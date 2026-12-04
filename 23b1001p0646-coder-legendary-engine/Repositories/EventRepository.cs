using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using EventPortal.Infrastructure;
using EventPortal.Models;

namespace EventPortal.Repositories
{
    public class EventRepository
    {
        public IList<Event> GetPublishedUpcoming()
        {
            const string sql = @"SELECT EventId, Title, Description, Location, StartAt, EndAt, IsPublished
                                 FROM dbo.Events
                                 WHERE IsPublished = 1 AND EndAt >= @Now
                                 ORDER BY StartAt;";
            var events = new List<Event>();
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@Now", SqlDbType.DateTime2).Value = DateTime.Now;
                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        events.Add(MapEvent(reader));
                    }
                }
            }

            return events;
        }

        public Event GetPublishedById(int eventId)
        {
            const string sql = @"SELECT EventId, Title, Description, Location, StartAt, EndAt, IsPublished
                                 FROM dbo.Events
                                 WHERE EventId = @EventId AND IsPublished = 1 AND EndAt >= @Now;";
            return GetOne(sql, eventId, true);
        }

        public Event GetById(int eventId)
        {
            const string sql = @"SELECT EventId, Title, Description, Location, StartAt, EndAt, IsPublished
                                 FROM dbo.Events WHERE EventId = @EventId;";
            return GetOne(sql, eventId, false);
        }

        public IList<Event> GetAll()
        {
            const string sql = @"SELECT EventId, Title, Description, Location, StartAt, EndAt, IsPublished
                                 FROM dbo.Events ORDER BY StartAt DESC;";
            var events = new List<Event>();
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        events.Add(MapEvent(reader));
                    }
                }
            }

            return events;
        }

        public int Save(Event item)
        {
            const string insert = @"INSERT INTO dbo.Events (Title, Description, Location, StartAt, EndAt, IsPublished)
                                    VALUES (@Title, @Description, @Location, @StartAt, @EndAt, @IsPublished);
                                    SELECT CAST(SCOPE_IDENTITY() AS INT);";
            const string update = @"UPDATE dbo.Events
                                    SET Title = @Title, Description = @Description, Location = @Location,
                                        StartAt = @StartAt, EndAt = @EndAt, IsPublished = @IsPublished,
                                        UpdatedAt = GETDATE()
                                    WHERE EventId = @EventId;";
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(item.EventId == 0 ? insert : update, connection))
            {
                AddEventParameters(command, item);
                connection.Open();
                if (item.EventId == 0)
                {
                    return (int)command.ExecuteScalar();
                }

                if (command.ExecuteNonQuery() == 0)
                {
                    throw new InvalidOperationException("The event no longer exists.");
                }

                return item.EventId;
            }
        }

        private static Event GetOne(string sql, int eventId, bool includeCurrentTime)
        {
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@EventId", SqlDbType.Int).Value = eventId;
                if (includeCurrentTime)
                {
                    command.Parameters.Add("@Now", SqlDbType.DateTime2).Value = DateTime.Now;
                }

                connection.Open();
                using (var reader = command.ExecuteReader(CommandBehavior.SingleRow))
                {
                    return reader.Read() ? MapEvent(reader) : null;
                }
            }
        }

        private static Event MapEvent(IDataRecord reader)
        {
            return new Event
            {
                EventId = reader.GetInt32(0),
                Title = reader.GetString(1),
                Description = reader.GetString(2),
                Location = reader.GetString(3),
                StartAt = reader.GetDateTime(4),
                EndAt = reader.GetDateTime(5),
                IsPublished = reader.GetBoolean(6)
            };
        }

        private static void AddEventParameters(SqlCommand command, Event item)
        {
            command.Parameters.Add("@Title", SqlDbType.NVarChar, 150).Value = item.Title;
            command.Parameters.Add("@Description", SqlDbType.NVarChar, -1).Value = item.Description;
            command.Parameters.Add("@Location", SqlDbType.NVarChar, 200).Value = item.Location;
            command.Parameters.Add("@StartAt", SqlDbType.DateTime2).Value = item.StartAt;
            command.Parameters.Add("@EndAt", SqlDbType.DateTime2).Value = item.EndAt;
            command.Parameters.Add("@IsPublished", SqlDbType.Bit).Value = item.IsPublished;
            if (item.EventId != 0)
            {
                command.Parameters.Add("@EventId", SqlDbType.Int).Value = item.EventId;
            }
        }
    }
}
