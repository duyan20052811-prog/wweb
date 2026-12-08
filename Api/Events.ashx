<%@ WebHandler Language="C#" Class="EventsApi" %>
using System.Linq;
using System.Data.SqlClient;
using System.Web;
using System.Web.Script.Serialization;
using EventHub.Services;

public class EventsApi : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        var q = (context.Request.QueryString["q"] ?? "").Trim().ToLower();
        context.Response.ContentType = "application/json";
        var serializer = new JavaScriptSerializer();
        try
        {
            var data = new EventService().GetUpcoming()
                .Where(e => e.Title.ToLower().Contains(q) || e.Location.ToLower().Contains(q))
                .Select(e => new { e.Id, e.Title, e.Location, Time = e.StartTime.ToString("dd/MM/yyyy HH:mm"), e.Remaining })
                .ToList();
            context.Response.Write(serializer.Serialize(data));
        }
        catch (SqlException)
        {
            context.Response.StatusCode = 503;
            context.Response.TrySkipIisCustomErrors = true;
            context.Response.Write(serializer.Serialize(new { error = "Không tải được danh sách sự kiện." }));
        }
    }

    public bool IsReusable { get { return false; } }
}