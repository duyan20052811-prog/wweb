using System;
using System.Globalization;
using System.Web;
using EventPortal.Models;
using EventPortal.Services;

namespace EventPortal.Admin
{
    public partial class EventEditPage : System.Web.UI.Page
    {
        private readonly EventService eventService = new EventService();
        private int eventId;

        protected void Page_Load(object sender, EventArgs e)
        {
            var requestedId = Request.QueryString["id"];
            if (!string.IsNullOrEmpty(requestedId)
                && (!int.TryParse(requestedId, out eventId) || eventId <= 0))
            {
                Response.Redirect(ResolveUrl("~/Admin/Events.aspx"), false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack && eventId != 0)
            {
                var item = eventService.GetById(eventId);
                if (item == null)
                {
                    Response.Redirect(ResolveUrl("~/Admin/Events.aspx"), false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                Heading.Text = "Cập nhật sự kiện";
                TitleText.Text = item.Title;
                DescriptionText.Text = item.Description;
                LocationText.Text = item.Location;
                StartAtText.Text = item.StartAt.ToString("yyyy-MM-ddTHH:mm", CultureInfo.InvariantCulture);
                EndAtText.Text = item.EndAt.ToString("yyyy-MM-ddTHH:mm", CultureInfo.InvariantCulture);
                PublishedCheck.Checked = item.IsPublished;
            }
        }

        protected void SaveButton_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            DateTime startAt;
            DateTime endAt;
            if (!DateTime.TryParseExact(StartAtText.Text, "yyyy-MM-ddTHH:mm", CultureInfo.InvariantCulture, DateTimeStyles.None, out startAt)
                || !DateTime.TryParseExact(EndAtText.Text, "yyyy-MM-ddTHH:mm", CultureInfo.InvariantCulture, DateTimeStyles.None, out endAt))
            {
                ShowError("Vui lòng chọn thời gian hợp lệ.");
                return;
            }

            try
            {
                eventService.Save(new Event
                {
                    EventId = eventId,
                    Title = TitleText.Text,
                    Description = DescriptionText.Text,
                    Location = LocationText.Text,
                    StartAt = startAt,
                    EndAt = endAt,
                    IsPublished = PublishedCheck.Checked
                });
                Response.Redirect(ResolveUrl("~/Admin/Events.aspx"), false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (ArgumentException exception)
            {
                ShowError(exception.Message);
            }
            catch (InvalidOperationException exception)
            {
                ShowError(exception.Message);
            }
        }

        private void ShowError(string message)
        {
            MessageLabel.Text = HttpUtility.HtmlEncode(message);
            MessageLabel.Visible = true;
        }
    }
}
