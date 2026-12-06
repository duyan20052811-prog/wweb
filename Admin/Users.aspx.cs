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
        if (e.CommandName != "delete" || !Int32.TryParse(Convert.ToString(e.CommandArgument), out id))
            return;

        if (new UserRepository().Delete(id))
            lblMessage.Text = "Đã xóa người dùng.";
        else
            lblMessage.Text = "Không thể xóa người dùng này (không tồn tại hoặc là quản trị viên hoạt động cuối cùng).";
        BindUsers();
    }

    private void BindUsers()
    {
        rptUsers.DataSource = new UserRepository().GetAll();
        rptUsers.DataBind();
    }
}
