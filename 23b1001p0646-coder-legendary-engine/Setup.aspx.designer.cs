namespace EventPortal
{
    public partial class SetupPage
    {
        protected global::System.Web.UI.WebControls.Panel SetupPanel;
        protected global::System.Web.UI.WebControls.ValidationSummary SetupValidation;
        protected global::System.Web.UI.WebControls.Label MessageLabel;
        protected global::System.Web.UI.WebControls.TextBox Username;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator UsernameRequired;
        protected global::System.Web.UI.WebControls.TextBox Password;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator PasswordRequired;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator PasswordLength;
        protected global::System.Web.UI.WebControls.TextBox ConfirmPassword;
        protected global::System.Web.UI.WebControls.CompareValidator PasswordMatch;
        protected global::System.Web.UI.WebControls.Button CreateButton;
        protected global::System.Web.UI.WebControls.Panel CompletePanel;
        protected global::System.Web.UI.WebControls.HyperLink LoginLink;
        protected global::System.Web.UI.WebControls.Panel AlreadyConfiguredPanel;
        protected global::System.Web.UI.WebControls.HyperLink ConfiguredLoginLink;
    }
}
