using System;
using System.Collections.Generic;
using System.Web;

public static class SessionHistory
{
    private const string HistoryKey = "PageVisitHistory";

    public static void Record(string pageName)
    {
        if (String.IsNullOrWhiteSpace(pageName)) return;

        var session = HttpContext.Current.Session;
        var history = session[HistoryKey] as List<string>;
        if (history == null)
        {
            history = new List<string>();
            session[HistoryKey] = history;
        }

        history.Add(pageName);
    }

    public static List<string> Get()
    {
        var session = HttpContext.Current.Session;
        var history = session[HistoryKey] as List<string>;
        return history == null
            ? new List<string>()
            : new List<string>(history);
    }
}
