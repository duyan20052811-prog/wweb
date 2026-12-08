using System;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using EventHub.Services;

public partial class AdminEventsPage : AdminPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            BindEvents();
    }

    protected void rptAdmin_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int id;
        if (e.CommandName != "delete" || !int.TryParse(Convert.ToString(e.CommandArgument), out id))
            return;

        try
        {
            if (!new EventService().Delete(id))
                lblMessage.Text = "Không tìm thấy sự kiện cần xóa.";
            else
                lblMessage.Text = "Đã xóa sự kiện.";
            BindEvents();
        }
        catch (SqlException ex)
        {
            if (ex.Number == 547)
                lblMessage.Text = "Không thể xóa sự kiện đã có người đăng ký.";
            else
                throw;
        }
    }

    private void BindEvents()
    {
        rptAdmin.DataSource = new EventService().GetAll();
        rptAdmin.DataBind();
    }
}
