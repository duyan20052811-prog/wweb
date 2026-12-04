using System;
using System.Globalization;
using System.Web;
using EventPortal.Services;

namespace EventPortal
{
    public partial class EventDetailsPage : System.Web.UI.Page
    {
        private readonly EventService eventService = new EventService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            int eventId;
            var item = int.TryParse(Request.QueryString["id"], out eventId)
                ? eventService.GetPublishedById(eventId)
                : null;
            if (item == null)
            {
                NotFoundPanel.Visible = true;
                return;
            }

            EventPanel.Visible = true;
            EventTitle.Text = HttpUtility.HtmlEncode(item.Title);
            EventDescription.Text = HttpUtility.HtmlEncode(item.Description).Replace("\r\n", "<br />").Replace("\n", "<br />");
            EventTime.Text = HttpUtility.HtmlEncode(string.Format(
                CultureInfo.GetCultureInfo("vi-VN"),
                "{0:dd/MM/yyyy HH:mm} – {1:dd/MM/yyyy HH:mm}",
                item.StartAt,
                item.EndAt));
            EventLocation.Text = HttpUtility.HtmlEncode(item.Location);
            RegisterLink.NavigateUrl = ResolveUrl("~/Register.aspx?id=" + item.EventId);
        }
    }
}
