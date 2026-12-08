using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using EventHub.Repositories;

public partial class AdminUsersPage : AdminPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            BindUsers();
    }

    protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int id;
        if (!Int32.TryParse(Convert.ToString(e.CommandArgument), out id))
            return;

        var users = new UserRepository();
        if (e.CommandName == "delete")
        {
            if (users.Delete(id))
                lblMessage.Text = "Đã xóa người dùng.";
            else
                lblMessage.Text = "Không thể xóa người dùng này (không tồn tại hoặc là quản trị viên hoạt động cuối cùng).";
        }
        else if (e.CommandName == "toggle-active")
        {
            if (Convert.ToString(Session["UserId"]) == id.ToString())
                lblMessage.Text = "Không thể khóa tài khoản đang đăng nhập.";
            else
            {
                var user = users.GetById(id);
                if (user == null)
                    lblMessage.Text = "Không tìm thấy người dùng.";
                else if (users.SetActive(id, !user.IsActive))
                    lblMessage.Text = user.IsActive ? "Đã khóa tài khoản." : "Đã mở khóa tài khoản.";
                else
                    lblMessage.Text = "Không thể khóa quản trị viên hoạt động cuối cùng.";
            }
        }
        BindUsers();
    }

    private void BindUsers()
    {
        rptUsers.DataSource = new UserRepository().GetAll();
        rptUsers.DataBind();
    }
}
