using System;
using System.Globalization;
using System.Web;
using EventPortal.Models;
using EventPortal.Services;

namespace EventPortal
{
    public partial class RegisterPage : System.Web.UI.Page
    {
        private readonly EventService eventService = new EventService();
        private readonly RegistrationService registrationService = new RegistrationService();

        protected void Page_Load(object sender, EventArgs e)
        {
            int eventId;
            var item = int.TryParse(Request.QueryString["id"], out eventId)
                ? eventService.GetPublishedById(eventId)
                : null;
            if (item == null)
            {
                UnavailablePanel.Visible = true;
                FormPanel.Visible = false;
                return;
            }

            if (!IsPostBack)
            {
                EventIdHidden.Value = item.EventId.ToString(CultureInfo.InvariantCulture);
                EventTitle.Text = HttpUtility.HtmlEncode(item.Title);
                EventTime.Text = HttpUtility.HtmlEncode(item.StartAt.ToString("dd/MM/yyyy HH:mm", CultureInfo.GetCultureInfo("vi-VN")));
                BackLink.NavigateUrl = ResolveUrl("~/EventDetails.aspx?id=" + item.EventId);
            }
        }

        protected void SubmitButton_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int eventId;
            Event item;
            if (!int.TryParse(EventIdHidden.Value, out eventId) || (item = eventService.GetPublishedById(eventId)) == null)
            {
                UnavailablePanel.Visible = true;
                FormPanel.Visible = false;
                return;
            }

            try
            {
                registrationService.Register(new Registration
                {
                    EventId = item.EventId,
                    FullName = FullName.Text,
                    Email = Email.Text
                });
                FormPanel.Visible = false;
                SuccessPanel.Visible = true;
            }
            catch (InvalidOperationException exception)
            {
                MessageLabel.Text = HttpUtility.HtmlEncode(exception.Message);
                MessageLabel.Visible = true;
            }
            catch (ArgumentException exception)
            {
                MessageLabel.Text = HttpUtility.HtmlEncode(exception.Message);
                MessageLabel.Visible = true;
            }
        }
    }
}
