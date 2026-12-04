using System;
using EventPortal.Services;

namespace EventPortal
{
    public partial class DefaultPage : System.Web.UI.Page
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
