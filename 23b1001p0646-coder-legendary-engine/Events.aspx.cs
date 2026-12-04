using System;
using EventHub.Services;

namespace EventHub
{
    public partial class EventsPage : System.Web.UI.Page
    {
        private readonly EventService eventService = new EventService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var events = eventService.GetPublishedUpcoming();
                EventsRepeater.DataSource = events;
                EventsRepeater.DataBind();
                EmptyPanel.Visible = events.Count == 0;
            }
        }
    }
}
