using System;
using EventHub.Repositories;
using EventHub.Services;

public partial class AdminRegistrationsPage : AdminPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int eventId;
            if (Int32.TryParse(Request.QueryString["id"], out eventId))
            {
                var item = new EventService().GetById(eventId);
                if (item != null)
                {
                    litEvent.Text = item.Title;
                    rptPeople.DataSource = new EventRepository().GetRegistrations(eventId);
                }
                else
                    lblMessage.Text = "Không tìm thấy sự kiện.";
            }
            else
            {
                litEvent.Text = "Tất cả người tham gia";
                rptPeople.DataSource = new EventRepository().GetRegistrations();
            }
            rptPeople.DataBind();
        }
    }
}
