using System;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class AdminDashboardPage : AdminPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;
        var events = new EventService().GetAll();
        int registered = 0, remaining = 0;
        foreach (var ev in events)
        {
            registered += ev.Registered;
            remaining += Math.Max(0, ev.Capacity - ev.Registered);
        }
        litEvents.Text = events.Count.ToString();
        litRegistered.Text = registered.ToString();
        litRemaining.Text = remaining.ToString();
        rptFill.DataSource = events.ConvertAll(x => new
        {
            x.Title,
            Percent = x.Capacity == 0 ? 0 : x.Registered * 100 / x.Capacity
        });
        rptFill.DataBind();
    }
}
