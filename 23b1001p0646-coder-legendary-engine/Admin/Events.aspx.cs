using System;
using EventPortal.Services;

namespace EventPortal.Admin
{
    public partial class EventsPage : System.Web.UI.Page
    {
        private readonly EventService eventService = new EventService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindEvents();
            }
        }

        private void BindEvents()
        {
            var events = eventService.GetAll();
            EventsGrid.DataSource = events;
            EventsGrid.DataBind();
            MessageLabel.Visible = events.Count == 0;
            if (events.Count == 0)
            {
                MessageLabel.Text = "Tạo sự kiện đầu tiên để bắt đầu quản lý.";
            }
        }
    }
}
