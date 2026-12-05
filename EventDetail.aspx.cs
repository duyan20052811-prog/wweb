using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class EventDetailPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;
        string id = Request.QueryString["id"];
        int number;
        int.TryParse(id, out number);
        imgEvent.ImageUrl = "~/Images/event-" + (Math.Abs((number + 2) % 3) + 1) + ".jpg";
        try
        {
            var item = new EventService().GetUpcoming().Find(x => x.Id.ToString() == id);
            if (item != null) { Fill(item.Title, item.StartTime, item.Location, "", "Số chỗ: " + item.Capacity); return; }
        }
        catch (SqlException)
        {
            SampleEvent ev = SampleData.Find(id);
            if (ev != null) { Fill(ev.Title, ev.StartTime, ev.Location, ev.Description, "Còn " + ev.Remaining + " chỗ"); return; }
        }
        pnlEvent.Visible = false;
        lblNotFound.Visible = true;
    }

    private void Fill(string title, DateTime time, string location, string description, string seats)
    {
        litTitle.Text = title;
        litTime.Text = time.ToString("dd/MM/yyyy HH:mm");
        litLocation.Text = location;
        litDescription.Text = description;
        litRemaining.Text = seats;
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        int id;
        if (!Page.IsValid || !int.TryParse(Request.QueryString["id"], out id)) return;
        try { lblMessage.Text = new EventService().Register(id, txtName.Text, txtEmail.Text); }
        catch (SqlException) { lblMessage.Text = "Chưa kết nối được database."; }
    }
}
