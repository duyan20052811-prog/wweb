using System;
using System.Globalization;
using System.Web;
using System.Web.Security;
using EventHub.Models;
using EventHub.Services;

namespace EventHub
{
    public partial class RegisterPage : System.Web.UI.Page
    {
        private readonly EventService eventService = new EventService();
        private readonly RegistrationService registrationService = new RegistrationService();
        private readonly AttendeeService attendeeService = new AttendeeService();
        private EventHub.Models.Attendee attendee;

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
                    FormsAuthentication.RedirectToLoginPage();
                }

                return;
            }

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

            attendee = attendeeService.GetByEmail(Context.User.Identity.Name);
            if (attendee == null)
            {
                FormsAuthentication.SignOut();
                FormsAuthentication.RedirectToLoginPage();
                return;
            }

            EventTitle.Text = HttpUtility.HtmlEncode(item.Title);
            EventTime.Text = HttpUtility.HtmlEncode(item.StartAt.ToString("dd/MM/yyyy HH:mm", CultureInfo.GetCultureInfo("vi-VN")));
            AttendeeName.Text = HttpUtility.HtmlEncode(attendee.FullName);
            AttendeeEmail.Text = HttpUtility.HtmlEncode(attendee.Email);
            BackLink.NavigateUrl = ResolveUrl("~/EventDetail.aspx?id=" + item.EventId);
        }

        protected void SubmitButton_Click(object sender, EventArgs e)
        {
            if (!Context.User.IsInRole(AuthCookie.AttendeeRole) || attendee == null)
            {
                return;
            }

            int eventId;
            Event item;
            if (!int.TryParse(Request.QueryString["id"], out eventId)
                || (item = eventService.GetPublishedById(eventId)) == null)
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
                    AttendeeId = attendee.AttendeeId,
                    FullName = attendee.FullName,
                    Email = attendee.Email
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
