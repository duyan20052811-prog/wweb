using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class MyEventsPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        int userId;
        if (!Int32.TryParse(Convert.ToString(Session["UserId"]), out userId))
        {
            Response.Redirect("~/Login.aspx?ReturnUrl=" + HttpUtility.UrlEncode(Request.RawUrl), false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }
        if (!IsPostBack)
            BindMyEvents(userId);
    }

    protected void rptMine_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int userId, registrationId;
        if (e.CommandName != "cancel" ||
            !Int32.TryParse(Convert.ToString(Session["UserId"]), out userId) ||
            !Int32.TryParse(Convert.ToString(e.CommandArgument), out registrationId))
            return;

        lblMessage.Text = new EventService().CancelRegistration(registrationId, userId)
            ? "Đã hủy đăng ký."
            : "Không tìm thấy đăng ký cần hủy.";
        BindMyEvents(userId);
    }

    private void BindMyEvents(int userId)
    {
        rptMine.DataSource = new EventService().GetForUser(userId);
        rptMine.DataBind();
    }
}
