using System;

namespace EUCGarage.Models
{
    internal static class DemoAccounts
    {
        // The two accounts used to test the login page.
        internal static string GetRole(string email, string password)
        {
            if (email.Equals("admin@eucgarage.test", StringComparison.OrdinalIgnoreCase) && password == "Admin123!")
                return "Admin";
            if (email.Equals("user@eucgarage.test", StringComparison.OrdinalIgnoreCase) && password == "User123!")
                return "Member";
            return null;
        }
    }
}
