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

        public List<EventItem> GetAll()
        {
            return _repo.GetAll();
        }

        public EventItem GetById(int id)
        {
            return _repo.GetById(id);
        }

        public List<EventItem> GetForUser(int userId)
        {
            return _repo.GetForUser(userId);
        }

        public bool CancelRegistration(int registrationId, int userId)
        {
            return _repo.CancelRegistration(registrationId, userId);
        }

        public bool Save(EventItem item)
        {
            item.Title = (item.Title ?? "").Trim();
            item.Location = (item.Location ?? "").Trim();
            item.Description = (item.Description ?? "").Trim();
            if (item.Title == "" || item.Location == "" || item.Capacity < 1)
                throw new System.ArgumentException("Thông tin sự kiện chưa hợp lệ.");
            return _repo.Save(item);
        }

        public bool Delete(int id)
        {
            return _repo.Delete(id);
        }

        public string Register(int eventId, string name, string email, int? userId)
        {
            name = (name ?? "").Trim();
            email = (email ?? "").Trim().ToLowerInvariant();
            if (name == "" || !email.Contains("@"))
                return "Họ tên hoặc email chưa hợp lệ.";
            try
            {
                return _repo.AddRegistration(eventId, name, email, userId)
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
