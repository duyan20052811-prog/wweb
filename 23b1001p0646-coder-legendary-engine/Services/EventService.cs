using System;
using System.Collections.Generic;
using EventPortal.Models;
using EventPortal.Repositories;

namespace EventPortal.Services
{
    public class EventService
    {
        private readonly EventRepository repository = new EventRepository();

        public IList<Event> GetPublishedUpcoming()
        {
            return repository.GetPublishedUpcoming();
        }

        public Event GetPublishedById(int eventId)
        {
            return eventId > 0 ? repository.GetPublishedById(eventId) : null;
        }

        public Event GetById(int eventId)
        {
            return eventId > 0 ? repository.GetById(eventId) : null;
        }

        public IList<Event> GetAll()
        {
            return repository.GetAll();
        }

        public int Save(Event item)
        {
            if (item == null)
            {
                throw new ArgumentNullException("item");
            }

            item.Title = (item.Title ?? string.Empty).Trim();
            item.Description = (item.Description ?? string.Empty).Trim();
            item.Location = (item.Location ?? string.Empty).Trim();
            if (item.Title.Length == 0 || item.Title.Length > 150)
            {
                throw new ArgumentException("Tên sự kiện không được để trống và tối đa 150 ký tự.");
            }

            if (item.Description.Length == 0 || item.Location.Length == 0 || item.Location.Length > 200)
            {
                throw new ArgumentException("Vui lòng nhập mô tả và địa điểm hợp lệ.");
            }

            if (item.EndAt <= item.StartAt)
            {
                throw new ArgumentException("Thời gian kết thúc phải sau thời gian bắt đầu.");
            }

            return repository.Save(item);
        }
    }
}
