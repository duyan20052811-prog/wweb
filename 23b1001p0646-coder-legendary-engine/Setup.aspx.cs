using System;
using System.Data.SqlClient;
using System.Web;
using EventHub.Services;

namespace EventHub
{
    public partial class SetupPage : System.Web.UI.Page
    {
        private readonly AdminService adminService = new AdminService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && adminService.Exists())
            {
                SetupPanel.Visible = false;
                AlreadyConfiguredPanel.Visible = true;
            }
        }

        protected void CreateButton_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                adminService.CreateFirst(Username.Text, Password.Text);
                SetupPanel.Visible = false;
                CompletePanel.Visible = true;
            }
            catch (SqlException exception)
            {
                if (exception.Number != 51001)
                {
                    throw;
                }

                SetupPanel.Visible = false;
                AlreadyConfiguredPanel.Visible = true;
            }
            catch (ArgumentException exception)
            {
                MessageLabel.Text = HttpUtility.HtmlEncode(exception.Message);
                MessageLabel.Visible = true;
            }
        }
    }
}
