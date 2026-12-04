using System;
using System.Web;
using EventPortal.Services;

namespace EventPortal.Admin
{
    public partial class RegistrationsPage : System.Web.UI.Page
    {
        private readonly EventService eventService = new EventService();
        private readonly RegistrationService registrationService = new RegistrationService();
        private int eventId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!int.TryParse(Request.QueryString["eventId"], out eventId) || eventId <= 0)
            {
                Response.Redirect(ResolveUrl("~/Admin/Events.aspx"), false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                var item = eventService.GetById(eventId);
                if (item == null)
                {
                    Response.Redirect(ResolveUrl("~/Admin/Events.aspx"), false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                EventTitle.Text = HttpUtility.HtmlEncode(item.Title);
                BindRegistrations();
            }
        }

        protected void RegistrationsGrid_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            var registrationId = Convert.ToInt32(RegistrationsGrid.DataKeys[e.RowIndex].Value);
            registrationService.Delete(registrationId, eventId);
            BindRegistrations();
            e.Cancel = true;
        }

        private void BindRegistrations()
        {
            var registrations = registrationService.GetByEvent(eventId);
            RegistrationsGrid.DataSource = registrations;
            RegistrationsGrid.DataBind();
            MessageLabel.Visible = registrations.Count == 0;
            if (registrations.Count == 0)
            {
                MessageLabel.Text = "Chưa có người đăng ký sự kiện này.";
            }
        }
    }
}
