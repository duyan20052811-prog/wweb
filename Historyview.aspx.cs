using System;
using System.Web.UI;

public partial class HistoryViewPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string accessCode = Convert.ToString(Session["AccessCode"]);
            lblAccessCode.Text = String.IsNullOrEmpty(accessCode)
                ? "Chưa có mã định danh truy cập trong phiên này."
                : "Mã định danh truy cập: " + Server.HtmlEncode(accessCode);

            rptHistory.DataSource = SessionHistory.Get();
            rptHistory.DataBind();
        }
    }
}
