using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminEventsPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            rptAdmin.DataSource = SampleData.Events();
            rptAdmin.DataBind();
        }
    }

    protected void rptAdmin_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        lblMessage.Text = "Giao diện mẫu: chức năng xóa chưa được nối.";
    }
}
