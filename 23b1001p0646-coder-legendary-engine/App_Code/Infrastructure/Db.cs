using System.Configuration;
using System.Data.SqlClient;

namespace EventHub.Infrastructure
{
    public static class Db
    {
        public static SqlConnection CreateConnection()
        {
            var setting = ConfigurationManager.ConnectionStrings["EventHub"];
            if (setting == null || string.IsNullOrWhiteSpace(setting.ConnectionString))
            {
                throw new ConfigurationErrorsException("Missing the EventHub connection string.");
            }

            return new SqlConnection(setting.ConnectionString);
        }
    }
}
