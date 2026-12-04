using System;
using System.Web;
using System.Web.Security;
using EventPortal.Services;

namespace EventPortal
{
    public partial class LoginPage : System.Web.UI.Page
    {
        private readonly AdminService adminService = new AdminService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetupLink.Visible = !adminService.Exists();
            }
        }

        protected void LoginButton_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            if (!adminService.Authenticate(Username.Text, Password.Text))
            {
                MessageLabel.Text = "Tên đăng nhập hoặc mật khẩu không chính xác.";
                MessageLabel.Visible = true;
                return;
            }

            FormsAuthentication.SetAuthCookie(Username.Text.Trim(), RememberMe.Checked);
            var returnUrl = Request.QueryString["ReturnUrl"];
            Uri redirectUri;
            var destination = ResolveUrl("~/Admin/Events.aspx");
            if (!string.IsNullOrEmpty(returnUrl)
                && Uri.TryCreate(Request.Url, returnUrl, out redirectUri)
                && redirectUri.Scheme == Request.Url.Scheme
                && redirectUri.Host == Request.Url.Host
                && redirectUri.Port == Request.Url.Port)
            {
                destination = redirectUri.AbsoluteUri;
            }

            Response.Redirect(destination, false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
