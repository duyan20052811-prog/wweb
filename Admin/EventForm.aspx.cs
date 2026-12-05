using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminEventFormPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;
        SampleEvent ev = SampleData.Find(Request.QueryString["id"]);
        if (ev == null) return;
        txtTitle.Text = ev.Title;
        txtLocation.Text = ev.Location;
        txtStart.Text = ev.StartTime.ToString("yyyy-MM-dd'T'HH:mm");
        txtCapacity.Text = ev.Capacity.ToString();
        txtDescription.Text = ev.Description;
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (Page.IsValid) lblMessage.Text = "Giao diện mẫu: chức năng lưu chưa được nối.";
    }
}
