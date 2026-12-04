using System.Configuration;
using System.Data.SqlClient;

namespace EventPortal.Infrastructure
{
    public static class Db
    {
        public static SqlConnection CreateConnection()
        {
            var setting = ConfigurationManager.ConnectionStrings["EventPortal"];
            if (setting == null || string.IsNullOrWhiteSpace(setting.ConnectionString))
            {
                throw new ConfigurationErrorsException("Missing the EventPortal connection string.");
            }

            return new SqlConnection(setting.ConnectionString);
        }
    }
}
