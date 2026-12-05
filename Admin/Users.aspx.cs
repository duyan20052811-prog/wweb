using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class AdminUsersPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            rptUsers.DataSource = new[] {
                new { Code = "NV001", Name = "Nhân viên mẫu A", Department = "Kỹ thuật", Email = "a@example.com", Role = "Quản trị" },
                new { Code = "NV002", Name = "Nhân viên mẫu B", Department = "Nhân sự", Email = "b@example.com", Role = "Nhân viên" }
            };
            rptUsers.DataBind();
        }
    }

    protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        lblMessage.Text = "Giao diện mẫu: chức năng khóa tài khoản chưa được nối.";
    }
}
