using System;

namespace EventHub.Models
{
    public class EventItem
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Location { get; set; }
        public DateTime StartTime { get; set; }
        public int Capacity { get; set; }
        public string Description { get; set; }
        public int Registered { get; set; }
        public int Remaining { get { return Math.Max(0, Capacity - Registered); } }
        public int RegistrationId { get; set; }
    }
}