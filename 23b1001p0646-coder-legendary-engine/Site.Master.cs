using System;

namespace EventPortal
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var authenticated = Context.User != null && Context.User.Identity.IsAuthenticated;
            AdminLink.Visible = authenticated;
            LogoutLink.Visible = authenticated;
            LoginLink.Visible = !authenticated;
        }
    }
}
