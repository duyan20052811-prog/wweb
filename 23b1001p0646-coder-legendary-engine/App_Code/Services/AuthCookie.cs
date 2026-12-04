using System;
using System.Web;
using System.Web.Security;

namespace EventHub.Services
{
    public static class AuthCookie
    {
        public const string AdminRole = "admin";
        public const string AttendeeRole = "attendee";

        public static void SignIn(HttpRequest request, HttpResponse response, string name, string role, bool persistent)
        {
            var now = DateTime.Now;
            var ticket = new FormsAuthenticationTicket(
                1,
                name,
                now,
                now.AddMinutes(FormsAuthentication.Timeout.TotalMinutes),
                persistent,
                role,
                FormsAuthentication.FormsCookiePath);
            var cookie = new HttpCookie(FormsAuthentication.FormsCookieName, FormsAuthentication.Encrypt(ticket))
            {
                HttpOnly = true,
                Secure = request.IsSecureConnection,
                Path = FormsAuthentication.FormsCookiePath
            };

            if (persistent)
            {
                cookie.Expires = ticket.Expiration;
            }

            response.Cookies.Add(cookie);
        }

        public static string GetRole(HttpContext context)
        {
            return context.User != null && context.User.Identity.IsAuthenticated
                && context.User.IsInRole(AdminRole)
                ? AdminRole
                : context.User != null && context.User.Identity.IsAuthenticated
                    && context.User.IsInRole(AttendeeRole)
                    ? AttendeeRole
                    : string.Empty;
        }
    }
}
