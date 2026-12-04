using System;
using System.Web.Security;
using EventHub.Models;
using EventHub.Services;

namespace EventHub
{
    public partial class LoginPage : System.Web.UI.Page
    {
        private readonly AdminService adminService = new AdminService();
        private readonly AttendeeService attendeeService = new AttendeeService();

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

            var role = string.Empty;
            var identity = Username.Text.Trim();
            Attendee attendee = null;
            if (adminService.Authenticate(identity, Password.Text))
            {
                role = AuthCookie.AdminRole;
            }
            else
            {
                attendee = attendeeService.Authenticate(identity, Password.Text);
                if (attendee != null)
                {
                    role = AuthCookie.AttendeeRole;
                    identity = attendee.Email;
                }
            }

            if (role.Length == 0)
            {
                MessageLabel.Text = "Tên đăng nhập hoặc mật khẩu không chính xác.";
                MessageLabel.Visible = true;
                return;
            }

            AuthCookie.SignIn(Request, Response, identity, role, RememberMe.Checked);
            var returnUrl = Request.QueryString["ReturnUrl"];
            Uri redirectUri;
            var destination = role == AuthCookie.AdminRole
                ? ResolveUrl("~/Admin/Events.aspx")
                : ResolveUrl("~/MyEvents.aspx");
            if (!string.IsNullOrEmpty(returnUrl)
                && Uri.TryCreate(Request.Url, returnUrl, out redirectUri)
                && redirectUri.Scheme == Request.Url.Scheme
                && redirectUri.Host == Request.Url.Host
                && redirectUri.Port == Request.Url.Port
                && (role == AuthCookie.AdminRole || !IsAdminPath(redirectUri.AbsolutePath)))
            {
                destination = redirectUri.AbsoluteUri;
            }

            Response.Redirect(destination, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private bool IsAdminPath(string path)
        {
            var applicationPath = Request.ApplicationPath.TrimEnd('/');
            var adminPath = applicationPath + "/Admin/";
            return path.StartsWith(adminPath, StringComparison.OrdinalIgnoreCase);
        }
    }
}
