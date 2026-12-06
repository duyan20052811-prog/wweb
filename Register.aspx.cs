using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class RegisterPage : Page
{
    protected void btnCreate_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        try
        {
            new UserService().Register(
                txtCode.Text, txtName.Text, ddlDepartment.SelectedValue,
                txtEmail.Text, txtPassword.Text);
            lblMessage.Text = "Tạo tài khoản thành công. Bạn có thể đăng nhập.";
            txtPassword.Text = "";
            txtConfirm.Text = "";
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
