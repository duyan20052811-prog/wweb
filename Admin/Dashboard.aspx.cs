using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class AdminDashboardPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;
        var events = SampleData.Events();
        int registered = 0, remaining = 0;
        foreach (var ev in events) { registered += ev.Registered; remaining += ev.Remaining; }
        litEvents.Text = events.Count.ToString();
        litRegistered.Text = registered.ToString();
        litRemaining.Text = remaining.ToString();
        rptFill.DataSource = events.ConvertAll(x => new { x.Title, Percent = x.Registered * 100 / x.Capacity });
        rptFill.DataBind();
    }
}
