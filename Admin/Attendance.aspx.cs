using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Models;
using EventHub.Repositories;
using EventHub.Services;

public partial class AdminAttendancePage : AdminPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindEvents();
            BindAttendance();
        }
    }

    protected void ddlEvent_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindAttendance();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        int eventId;
        if (!Int32.TryParse(ddlEvent.SelectedValue, out eventId))
        {
            lblMessage.Text = "Chọn sự kiện cần điểm danh.";
            return;
        }

        var registrations = new List<RegistrationItem>();
        foreach (RepeaterItem item in rptAttend.Items)
        {
            var idField = item.FindControl("hidRegistrationId") as HiddenField;
            var checkBox = item.FindControl("chkPresent") as CheckBox;
            int registrationId;
            if (idField == null || checkBox == null ||
                !Int32.TryParse(idField.Value, out registrationId))
                continue;
            registrations.Add(new RegistrationItem
            {
                Id = registrationId,
                IsPresent = checkBox.Checked
            });
        }

        new AttendanceRepository().SaveForEvent(eventId, registrations);
        lblMessage.Text = "Đã lưu điểm danh.";
        BindAttendance();
    }

    private void BindEvents()
    {
        var events = new EventService().GetAll();
        ddlEvent.DataSource = events;
        ddlEvent.DataTextField = "Title";
        ddlEvent.DataValueField = "Id";
        ddlEvent.DataBind();
        int requestedId;
        if (Int32.TryParse(Request.QueryString["id"], out requestedId) &&
            ddlEvent.Items.FindByValue(requestedId.ToString()) != null)
            ddlEvent.SelectedValue = requestedId.ToString();
    }

    private void BindAttendance()
    {
        int eventId;
        if (!Int32.TryParse(ddlEvent.SelectedValue, out eventId))
        {
            rptAttend.DataSource = null;
            rptAttend.DataBind();
            return;
        }
        rptAttend.DataSource = new EventRepository().GetRegistrations(eventId);
        rptAttend.DataBind();
    }
}
