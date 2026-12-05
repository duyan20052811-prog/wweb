using System.Collections.Generic;
using System.Data.SqlClient;
using EventHub.Models;
using EventHub.Repositories;

namespace EventHub.Services
{
    public class EventService
    {
        private readonly EventRepository _repo = new EventRepository();

        public List<EventItem> GetUpcoming()
        {
            return _repo.GetUpcoming();
        }

        public string Register(int eventId, string name, string email)
        {
            name = (name ?? "").Trim();
            email = (email ?? "").Trim().ToLower();
            if (name == "" || !email.Contains("@"))
                return "Họ tên hoặc email chưa hợp lệ.";
            try
            {
                return _repo.AddRegistration(eventId, name, email)
                    ? "Đăng ký thành công!"
                    : "Sự kiện đã hết chỗ hoặc không còn mở đăng ký.";
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627 || ex.Number == 2601)
                    return "Email này đã đăng ký sự kiện.";
                throw;
            }
        }
    }
}
