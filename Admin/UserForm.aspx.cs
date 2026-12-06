using System;
using System.Data.SqlClient;
using System.Web.UI;
using EventHub.Models;
using EventHub.Services;

public partial class AdminUserFormPage : AdminPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;
        int id;
        if (!Int32.TryParse(Request.QueryString["id"], out id)) return;

        UserAccount user = new UserService().GetById(id);
        if (user == null)
        {
            lblMessage.Text = "Không tìm thấy người dùng.";
            btnSave.Enabled = false;
            return;
        }
        txtCode.Text = user.Code;
        txtName.Text = user.Name;
        txtDepartment.Text = user.Department;
        txtEmail.Text = user.Email;
        ddlRole.SelectedValue = user.Role;
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        if (txtPassword.Text != txtConfirm.Text)
        {
            lblMessage.Text = "Mật khẩu nhập lại không khớp.";
            return;
        }

        int id;
        if (!Int32.TryParse(Request.QueryString["id"], out id))
            id = 0;
        try
        {
            bool saved = new UserService().Save(new UserAccount
            {
                Id = id,
                Code = txtCode.Text,
                Name = txtName.Text,
                Department = txtDepartment.Text,
                Email = txtEmail.Text,
                Role = ddlRole.SelectedValue
            }, txtPassword.Text);
            if (!saved)
            {
                lblMessage.Text = "Không thể cập nhật người dùng: không tồn tại hoặc không được hạ quyền quản trị viên cuối cùng.";
                return;
            }
            Response.Redirect("Users.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        catch (ArgumentException ex)
        {
            lblMessage.Text = Server.HtmlEncode(ex.Message);
        }
        catch (SqlException ex)
        {
            if (ex.Number == 2627 || ex.Number == 2601)
                lblMessage.Text = "Mã nhân viên hoặc email đã được sử dụng.";
            else
                throw;
        }
    }
}
