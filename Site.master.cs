using System;
using System.Web.UI;

public partial class SiteMaster : MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string pageName = Page.Title;
        if (String.IsNullOrWhiteSpace(pageName))
            pageName = Request.Url.AbsolutePath;

        SessionHistory.Record(pageName);
    }
}
