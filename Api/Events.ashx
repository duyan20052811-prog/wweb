<%@ WebHandler Language="C#" Class="EventsApi" %>
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;

public class EventsApi : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        var q = (context.Request.QueryString["q"] ?? "").Trim().ToLower();
        var data = SampleData.Events()
            .Where(e => e.Title.ToLower().Contains(q) || e.Location.ToLower().Contains(q))
            .Select(e => new { e.Id, e.Title, e.Location, Time = e.StartTime.ToString("dd/MM/yyyy HH:mm"), e.Remaining });
        context.Response.ContentType = "application/json";
        context.Response.Write(new JavaScriptSerializer().Serialize(data));
    }

    public bool IsReusable { get { return false; } }
}
