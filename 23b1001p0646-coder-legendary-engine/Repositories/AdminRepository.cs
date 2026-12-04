using System.Data;
using System.Data.SqlClient;
using EventPortal.Infrastructure;

namespace EventPortal.Repositories
{
    public class AdminRepository
    {
        public bool Exists()
        {
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand("SELECT CASE WHEN EXISTS (SELECT 1 FROM dbo.Admins) THEN 1 ELSE 0 END;", connection))
            {
                connection.Open();
                return (int)command.ExecuteScalar() == 1;
            }
        }

        public void CreateFirst(string username, string salt, string hash)
        {
            using (var connection = Db.CreateConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction(IsolationLevel.Serializable))
                using (var command = new SqlCommand(
                    "DECLARE @result INT; EXEC @result = sys.sp_getapplock @Resource = N'EventPortal.CreateFirstAdmin', @LockMode = N'Exclusive', @LockOwner = N'Transaction', @LockTimeout = 10000; IF @result < 0 THROW 51000, 'Could not acquire administrator setup lock.', 1; IF EXISTS (SELECT 1 FROM dbo.Admins) THROW 51001, 'An administrator already exists.', 1; INSERT INTO dbo.Admins (Username, PasswordSalt, PasswordHash) VALUES (@Username, @PasswordSalt, @PasswordHash);",
                    connection, transaction))
                {
                    command.Parameters.Add("@Username", SqlDbType.NVarChar, 100).Value = username;
                    command.Parameters.Add("@PasswordSalt", SqlDbType.VarChar, 64).Value = salt;
                    command.Parameters.Add("@PasswordHash", SqlDbType.VarChar, 128).Value = hash;
                    command.ExecuteNonQuery();
                    transaction.Commit();
                }
            }
        }

        public bool Verify(string username, out string salt, out string hash)
        {
            const string sql = "SELECT PasswordSalt, PasswordHash FROM dbo.Admins WHERE Username = @Username;";
            using (var connection = Db.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@Username", SqlDbType.NVarChar, 100).Value = username;
                connection.Open();
                using (var reader = command.ExecuteReader(CommandBehavior.SingleRow))
                {
                    if (!reader.Read())
                    {
                        salt = null;
                        hash = null;
                        return false;
                    }

                    salt = reader.GetString(0);
                    hash = reader.GetString(1);
                    return true;
                }
            }
        }
    }
}
