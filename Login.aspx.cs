using System;
using System.Web.UI;
using EventHub.Models;
using EventHub.Services;

public partial class LoginPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && Request.QueryString["logout"] == "1")
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        UserAccount user = new UserService().Authenticate(txtUser.Text, txtPassword.Text);
        if (user == null)
        {
            lblMessage.Text = "Mã nhân viên hoặc mật khẩu không đúng.";
            return;
        }

        Session["UserId"] = user.Id;
        Session["UserCode"] = user.Code;
        Session["UserName"] = user.Name;
        Session["UserEmail"] = user.Email;
        Session["UserRole"] = user.Role;

        string returnUrl = Request.QueryString["ReturnUrl"];
        if (IsLocalReturnUrl(returnUrl))
            Response.Redirect(returnUrl, false);
        else
            Response.Redirect("~/Default.aspx", false);
        Context.ApplicationInstance.CompleteRequest();
    }

    private static bool IsLocalReturnUrl(string url)
    {
        return !String.IsNullOrEmpty(url) &&
            url.StartsWith("/", StringComparison.Ordinal) &&
            !url.StartsWith("//", StringComparison.Ordinal) &&
            !url.StartsWith("/\\", StringComparison.Ordinal);
    }
}
