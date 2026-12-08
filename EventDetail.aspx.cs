using System;
using System.Data.SqlClient;
using System.Web.UI;
using EventHub.Services;

public partial class EventDetailPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack)
            return;

        txtName.ReadOnly = true;
        txtEmail.ReadOnly = true;

        bool isLoggedIn = Session["UserId"] is int;
        btnRegister.Enabled = isLoggedIn;

        if (isLoggedIn)
        {
            txtName.Text = Convert.ToString(Session["UserName"]);
            txtEmail.Text = Convert.ToString(Session["UserEmail"]);
        }
        else
        {
            lblMessage.Text = "Vui lòng đăng nhập để đăng ký tham gia.";
        }

        int eventId;

        if (!TryGetEventId(out eventId))
        {
            ShowNotFound();
            return;
        }

        imgEvent.ImageUrl =
            "~/Images/event-" + ((eventId % 3 + 2) % 3 + 1) + ".jpg";

        try
        {
            var eventService = new EventService();
            var item = eventService.GetUpcoming().Find(x => x.Id == eventId);

            if (item != null)
            {
                Fill(
                    item.Title,
                    item.StartTime,
                    item.Location,
                    item.Description,
                    "Còn " + item.Remaining + " chỗ"
                );
                return;
            }
        }
        catch (SqlException)
        {
            SampleEvent sample = SampleData.Find(eventId.ToString());

            if (sample != null)
            {
                btnRegister.Enabled = false;
                lblMessage.Text = "Chưa kết nối được database.";

                Fill(
                    sample.Title,
                    sample.StartTime,
                    sample.Location,
                    sample.Description,
                    "Còn " + sample.Remaining + " chỗ"
                );
                return;
            }
        }

        ShowNotFound();
    }

    private bool TryGetEventId(out int eventId)
    {
        return int.TryParse(Request.QueryString["id"], out eventId)
            && eventId > 0;
    }

    private void Fill(
        string title,
        DateTime time,
        string location,
        string description,
        string seats)
    {
        litTitle.Text = title;
        litTime.Text = time.ToString("dd/MM/yyyy HH:mm");
        litLocation.Text = location;
        litDescription.Text = description;
        litRemaining.Text = seats;
    }

    private void ShowNotFound()
    {
        pnlEvent.Visible = false;
        lblNotFound.Visible = true;
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        int eventId;

        if (!TryGetEventId(out eventId))
        {
            lblMessage.Text = "Không tìm thấy sự kiện.";
            return;
        }

        if (!(Session["UserId"] is int))
        {
            lblMessage.Text = "Vui lòng đăng nhập để đăng ký tham gia.";
            return;
        }

        if (!Page.IsValid)
        {
            lblMessage.Text = "Thông tin đăng ký chưa hợp lệ.";
            return;
        }

        int userId = (int)Session["UserId"];

        try
        {
            var user = new UserService().GetById(userId);

            if (user == null || !user.IsActive)
            {
                lblMessage.Text = "Tài khoản không còn hoạt động. Đăng nhập lại.";
                return;
            }

            txtName.Text = user.Name;
            txtEmail.Text = user.Email;

            var eventService = new EventService();

            lblMessage.Text = eventService.Register(
                eventId,
                user.Name,
                user.Email,
                userId
            );

            try
            {
                var updatedEvent = eventService.GetUpcoming()
                    .Find(x => x.Id == eventId);

                litRemaining.Text = updatedEvent != null
                    ? "Còn " + updatedEvent.Remaining + " chỗ"
                    : "Sự kiện không còn mở đăng ký.";
            }
            catch (SqlException)
            {
                litRemaining.Text = "Chưa cập nhật được số chỗ còn lại.";
            }
        }
        catch (SqlException)
        {
            lblMessage.Text = "Chưa kết nối được database.";
        }
    }
}