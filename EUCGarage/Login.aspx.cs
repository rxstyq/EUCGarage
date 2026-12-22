using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using EUCGarage.Models;

namespace EUCGarage
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            if (Session["SignUpSuccess"] != null)
            {
                SuccessPanel.Visible = true;
                Session.Remove("SignUpSuccess");
                return;
            }
            // An authenticated member sent here by URL authorization sees a clear message.
            if (User.Identity.IsAuthenticated)
            {
                if (!String.IsNullOrEmpty(Request.QueryString["ReturnUrl"]))
                    DeniedPanel.Visible = true;
                else
                    Response.Redirect("~/Home.aspx");
            }
        }

        protected void SignIn_Click(object sender, EventArgs e)
        {
            Page.Validate("Login");
            if (!Page.IsValid) return;
            string email = Email.Text.Trim().ToLowerInvariant();
            string role = DemoAccounts.GetRole(email, Password.Text);
            if (role == null)
            {
                LoginError.Text = "Email or password is incorrect.";
                return;
            }

            // Forms Authentication encrypts and signs the ticket containing the role.
            var ticket = new FormsAuthenticationTicket(1, email, DateTime.Now,
                DateTime.Now.AddMinutes(30), false, role, FormsAuthentication.FormsCookiePath);
            var cookie = new HttpCookie(FormsAuthentication.FormsCookieName, FormsAuthentication.Encrypt(ticket));
            cookie.HttpOnly = true;
            cookie.Secure = Request.IsSecureConnection;
            cookie.Path = FormsAuthentication.FormsCookiePath;
            Response.Cookies.Add(cookie);
            Response.Redirect("~/Home.aspx");
        }

        protected void SignUpButton_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/SignUp.aspx");
        }
    }
}
