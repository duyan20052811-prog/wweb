using System;
using System.Data.SqlClient;
using System.Web.UI;
using EventHub.Services;

public partial class _Default : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            try
            {
                rptEvents.DataSource = new EventService().GetUpcoming();
            }
            catch (SqlException)
            {
                // Du lieu mau de lam giao dien khi may chua co database
                rptEvents.DataSource = new[] {
                    new { Id = 1, Title = "Workshop ASP.NET (dữ liệu mẫu)", Location = "Phòng A101", StartTime = new DateTime(2027, 1, 15, 8, 0, 0) },
                    new { Id = 2, Title = "Ngày hội việc làm (dữ liệu mẫu)", Location = "Hội trường lớn", StartTime = new DateTime(2027, 2, 20, 9, 0, 0) }
                };
            }
            rptEvents.DataBind();
        }
    }
}
