using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class AdminAttendancePage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            rptAttend.DataSource = new[] {
                new { Code = "NV001", Name = "Nhân viên mẫu A", Department = "Kỹ thuật", Email = "a@example.com", Role = "Quản trị" },
                new { Code = "NV002", Name = "Nhân viên mẫu B", Department = "Nhân sự", Email = "b@example.com", Role = "Nhân viên" }
            };
            rptAttend.DataBind();
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        lblMessage.Text = "Giao diện mẫu: chức năng lưu điểm danh chưa được nối.";
    }
}
