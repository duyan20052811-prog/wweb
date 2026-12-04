using System;
using System.Web;
using EventHub.Services;

namespace EventHub
{
    public partial class CreateAccountPage : System.Web.UI.Page
    {
        private readonly AttendeeService attendeeService = new AttendeeService();

        protected void CreateButton_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                attendeeService.CreateAccount(FullName.Text, Email.Text, Password.Text);
                AuthCookie.SignIn(Request, Response, Email.Text.Trim().ToLowerInvariant(), AuthCookie.AttendeeRole, false);
                Response.Redirect(ResolveUrl("~/MyEvents.aspx"), false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (InvalidOperationException exception)
            {
                ShowError(exception.Message);
            }
            catch (ArgumentException exception)
            {
                ShowError(exception.Message);
            }
        }

        private void ShowError(string message)
        {
            MessageLabel.Text = HttpUtility.HtmlEncode(message);
            MessageLabel.Visible = true;
        }
    }
}
