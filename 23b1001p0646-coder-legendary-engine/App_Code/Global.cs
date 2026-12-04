using System;
using System.Security.Principal;
using System.Web;
using System.Web.Security;

namespace EventHub
{
    public class Global : HttpApplication
    {
        protected void Application_PostAuthenticateRequest(object sender, EventArgs e)
        {
            var cookie = Request.Cookies[FormsAuthentication.FormsCookieName];
            if (cookie == null || string.IsNullOrEmpty(cookie.Value))
            {
                return;
            }

            FormsAuthenticationTicket ticket;
            try
            {
                ticket = FormsAuthentication.Decrypt(cookie.Value);
            }
            catch (ArgumentException)
            {
                FormsAuthentication.SignOut();
                return;
            }

            if (ticket == null || ticket.Expired
                || (ticket.UserData != "admin" && ticket.UserData != "attendee"))
            {
                FormsAuthentication.SignOut();
                return;
            }

            Context.User = new GenericPrincipal(
                new FormsIdentity(ticket),
                new[] { ticket.UserData });
        }
    }
}
