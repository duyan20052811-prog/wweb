using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class MyEventsPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            rptMine.DataSource = SampleData.Events();
            rptMine.DataBind();
        }
    }

    protected void rptMine_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        lblMessage.Text = "Giao diện mẫu: chức năng hủy đăng ký chưa được nối.";
    }
}
