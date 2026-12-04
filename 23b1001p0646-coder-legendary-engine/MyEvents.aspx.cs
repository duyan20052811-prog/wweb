using System;
using EventHub.Services;

namespace EventHub
{
    public partial class MyEventsPage : System.Web.UI.Page
    {
        private readonly AttendeeService attendeeService = new AttendeeService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Context.User.IsInRole(AuthCookie.AttendeeRole))
            {
                if (Context.User.Identity.IsAuthenticated)
                {
                    Response.Redirect(ResolveUrl("~/Admin/Events.aspx"), false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    System.Web.Security.FormsAuthentication.RedirectToLoginPage();
                }

                return;
            }

            if (!IsPostBack)
            {
                var registrations = attendeeService.GetRegistrationsForEmail(Context.User.Identity.Name);
                RegistrationsRepeater.DataSource = registrations;
                RegistrationsRepeater.DataBind();
                EmptyPanel.Visible = registrations.Count == 0;
            }
        }
    }
}
