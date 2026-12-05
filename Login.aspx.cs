using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class LoginPage : Page
{
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (Page.IsValid) lblMessage.Text = "Giao diện mẫu: chức năng đăng nhập chưa được nối.";
    }
}
