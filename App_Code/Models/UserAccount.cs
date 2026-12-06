namespace EventHub.Models
{
    public class UserAccount
    {
        public int Id { get; set; }
        public string Code { get; set; }
        public string Name { get; set; }
        public string Department { get; set; }
        public string Email { get; set; }
        public string Role { get; set; }
        public string RoleDisplay { get { return Role == "Admin" ? "Quản trị" : "Nhân viên"; } }
        public bool IsActive { get; set; }
        public byte[] PasswordHash { get; set; }
        public byte[] PasswordSalt { get; set; }
    }
}
