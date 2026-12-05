using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class AdminRegistrationsPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SampleEvent ev = SampleData.Find(Request.QueryString["id"]);
        litEvent.Text = ev == null ? "Danh sách mẫu" : ev.Title;
        if (!IsPostBack)
        {
            rptPeople.DataSource = new[] {
                new { Code = "NV001", Name = "Nhân viên mẫu A", Department = "Kỹ thuật", Email = "a@example.com", Role = "Quản trị" },
                new { Code = "NV002", Name = "Nhân viên mẫu B", Department = "Nhân sự", Email = "b@example.com", Role = "Nhân viên" }
            };
            rptPeople.DataBind();
        }
    }
}
