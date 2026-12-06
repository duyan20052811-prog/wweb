namespace EventHub.Models
{
    public class RegistrationItem
    {
        public int Id { get; set; }
        public int EventId { get; set; }
        public string Code { get; set; }
        public string FullName { get; set; }
        public string Department { get; set; }
        public string Email { get; set; }
        public bool IsPresent { get; set; }
    }
}
