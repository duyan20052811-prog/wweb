namespace EventHub
{
    public partial class CreateAccountPage
    {
        protected global::System.Web.UI.WebControls.ValidationSummary AccountValidation;
        protected global::System.Web.UI.WebControls.Label MessageLabel;
        protected global::System.Web.UI.WebControls.TextBox FullName;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator FullNameRequired;
        protected global::System.Web.UI.WebControls.TextBox Email;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator EmailRequired;
        protected global::System.Web.UI.WebControls.TextBox Password;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator PasswordRequired;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator PasswordLength;
        protected global::System.Web.UI.WebControls.TextBox ConfirmPassword;
        protected global::System.Web.UI.WebControls.CompareValidator PasswordMatch;
        protected global::System.Web.UI.WebControls.Button CreateButton;
    }
}
