using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using EventHub.Models;

namespace EventHub.Repositories
{
    public class AttendanceRepository
    {
        private readonly string _cs =
            ConfigurationManager.ConnectionStrings["EventHubDb"].ConnectionString;

        public void SaveForEvent(int eventId, IList<RegistrationItem> registrations)
        {
            const string sql =
                "UPDATE a WITH (UPDLOCK, SERIALIZABLE) " +
                "SET IsPresent=@IsPresent, MarkedAt=CASE WHEN @IsPresent=1 THEN GETDATE() ELSE NULL END " +
                "FROM dbo.Attendance a INNER JOIN dbo.Registrations r ON r.Id=a.RegistrationId " +
                "WHERE a.RegistrationId=@RegistrationId AND r.EventId=@EventId; " +
                "IF @@ROWCOUNT=0 " +
                "INSERT INTO dbo.Attendance (RegistrationId, IsPresent, MarkedAt) " +
                "SELECT r.Id, @IsPresent, CASE WHEN @IsPresent=1 THEN GETDATE() ELSE NULL END " +
                "FROM dbo.Registrations r WHERE r.Id=@RegistrationId AND r.EventId=@EventId " +
                "AND NOT EXISTS (SELECT 1 FROM dbo.Attendance a WITH (UPDLOCK, SERIALIZABLE) " +
                "WHERE a.RegistrationId=r.Id);";

            using (var con = new SqlConnection(_cs))
            {
                con.Open();
                using (var transaction = con.BeginTransaction(IsolationLevel.Serializable))
                using (var cmd = new SqlCommand(sql, con, transaction))
                {
                    cmd.Parameters.Add("@RegistrationId", SqlDbType.Int);
                    cmd.Parameters.Add("@EventId", SqlDbType.Int).Value = eventId;
                    cmd.Parameters.Add("@IsPresent", SqlDbType.Bit);
                    try
                    {
                        foreach (RegistrationItem registration in registrations)
                        {
                            cmd.Parameters["@RegistrationId"].Value = registration.Id;
                            cmd.Parameters["@IsPresent"].Value = registration.IsPresent;
                            cmd.ExecuteNonQuery();
                        }
                        transaction.Commit();
                    }
                    catch
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }
    }
}
