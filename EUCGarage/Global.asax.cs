using System;
using System.Security.Principal;
using System.Threading;
using System.Web;
using System.Web.Security;

namespace EUCGarage
{
    public class Global : HttpApplication
    {
        protected void Application_PostAuthenticateRequest(object sender, EventArgs e)
        {
            var identity = Context.User == null ? null : Context.User.Identity as FormsIdentity;
            if (identity == null || !identity.IsAuthenticated) return;

            string role = identity.Ticket.UserData;
            string[] roles = role == "Admin" || role == "Member" ? new[] { role } : new string[0];
            var principal = new GenericPrincipal(identity, roles);
            Context.User = principal;
            Thread.CurrentPrincipal = principal;
        }
    }
}
