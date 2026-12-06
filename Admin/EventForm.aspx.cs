using System;
using System.Globalization;
using EventHub.Models;
using EventHub.Services;

public partial class AdminEventFormPage : AdminPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;
        int id;
        if (!int.TryParse(Request.QueryString["id"], out id)) return;

        EventItem item = new EventService().GetById(id);
        if (item == null)
        {
            lblMessage.Text = "Không tìm thấy sự kiện.";
            btnSave.Enabled = false;
            return;
        }
        txtTitle.Text = item.Title;
        txtLocation.Text = item.Location;
        txtStart.Text = item.StartTime.ToString("yyyy-MM-dd'T'HH:mm");
        txtCapacity.Text = item.Capacity.ToString();
        txtDescription.Text = item.Description;
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        int id, capacity;
        DateTime startTime;
        if (!Int32.TryParse(Request.QueryString["id"], out id))
            id = 0;
        if (!Int32.TryParse(txtCapacity.Text, out capacity) ||
            !DateTime.TryParseExact(txtStart.Text, "yyyy-MM-dd'T'HH:mm",
                CultureInfo.InvariantCulture, DateTimeStyles.None, out startTime))
        {
            lblMessage.Text = "Thời gian hoặc số chỗ không hợp lệ.";
            return;
        }

        try
        {
            bool saved = new EventService().Save(new EventItem
            {
                Id = id,
                Title = txtTitle.Text,
                Location = txtLocation.Text,
                StartTime = startTime,
                Capacity = capacity,
                Description = txtDescription.Text
            });
            if (!saved)
            {
                lblMessage.Text = "Không thể lưu: số chỗ không được ít hơn số người đã đăng ký.";
                return;
            }
            Response.Redirect("Events.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        catch (ArgumentException ex)
        {
            lblMessage.Text = Server.HtmlEncode(ex.Message);
        }
    }
}
