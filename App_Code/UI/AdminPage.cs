using System;
using System.Web;
using System.Web.UI;
using EventHub.Models;
using EventHub.Services;

public class AdminPage : Page
{
    protected override void OnLoad(EventArgs e)
    {
        int? userId = Session["UserId"] is int ? (int?)Session["UserId"] : null;
        UserAccount user = userId.HasValue
            ? new UserService().GetById(userId.Value)
            : null;
        if (user == null || !user.IsActive || user.Role != "Admin")
        {
            string returnUrl = HttpUtility.UrlEncode(Request.RawUrl);
            Response.Redirect("~/Login.aspx?ReturnUrl=" + returnUrl, false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }
        base.OnLoad(e);
    }
}
