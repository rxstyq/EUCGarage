using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EUCGarage
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            bool isAdmin = Context.User.IsInRole("Admin");
            AccountName.Text = Context.User.Identity.Name;
            AccountRole.Text = isAdmin ? "Administrator" : "Member";
            RestrictedNote.Visible = !isAdmin;

            // Disable both admin links for members, including keyboard navigation.
            ConfigureLink(MaintenanceLink, isAdmin);
            ConfigureLink(WorkshopLink, isAdmin);
            string current = Request.AppRelativeCurrentExecutionFilePath;
            foreach (HyperLink link in new[] { HomeLink, CollectionLink, MaintenanceLink, WorkshopLink })
            {
                if (link.NavigateUrl == current && link.Enabled)
                {
                    link.CssClass += " active";
                    link.Attributes["aria-current"] = "page";
                }
            }

            // Prevent the authenticated pages from being cached after logout.
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
        }

        private static void ConfigureLink(HyperLink link, bool allowed)
        {
            if (allowed) return;
            link.Enabled = false;
            link.NavigateUrl = String.Empty;
            link.CssClass += " disabled";
            link.Attributes["aria-disabled"] = "true";
        }

        protected void LogoutButton_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}
