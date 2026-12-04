using System;

namespace EventHub
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var authenticated = Context.User != null && Context.User.Identity.IsAuthenticated;
            var role = EventHub.Services.AuthCookie.GetRole(Context);
            MyEventsLink.Visible = role == EventHub.Services.AuthCookie.AttendeeRole;
            AdminLink.Visible = role == EventHub.Services.AuthCookie.AdminRole;
            CreateAccountLink.Visible = !authenticated;
            LogoutLink.Visible = authenticated;
            LoginLink.Visible = !authenticated;
        }
    }
}
