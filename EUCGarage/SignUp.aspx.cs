using System;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EUCGarage
{
    public partial class SignUp : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            BirthDate.Attributes["min"] = "1900-01-01";
            BirthDate.Attributes["max"] = DateTime.Today.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
        }

        protected void BirthDate_Validate(object source, ServerValidateEventArgs args)
        {
            DateTime date;
            args.IsValid = DateTime.TryParseExact(args.Value, "yyyy-MM-dd", CultureInfo.InvariantCulture,
                DateTimeStyles.None, out date) && date >= new DateTime(1900, 1, 1) && date <= DateTime.Today;
        }

        protected void Register_Click(object sender, EventArgs e)
        {
            // Validate again on the server even when client-side validation is disabled.
            Page.Validate("Register");
            if (!Page.IsValid) return;

            // Store only a one-time success flag, never registration data.
            Session["SignUpSuccess"] = true;
            Response.Redirect("~/Login.aspx");
        }
    }
}
