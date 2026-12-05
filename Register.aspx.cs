using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Services;

public partial class RegisterPage : Page
{
    protected void btnCreate_Click(object sender, EventArgs e)
    {
        if (Page.IsValid) lblMessage.Text = "Giao diện mẫu: chức năng tạo tài khoản chưa được nối.";
    }
}
