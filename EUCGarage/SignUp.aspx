<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="EUCGarage.SignUp" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sign up | EUC Garage</title>
    <link href="Content/site.css" rel="stylesheet" />
</head>
<body class="auth-page">
    <main class="auth-layout">
        <section class="auth-image">
            <div class="brand"><span class="brand-mark">E</span> EUC<span>GARAGE</span></div>
            <div class="auth-image-copy"><p class="eyebrow">SIGN UP</p><h1>Create an account.</h1><p>Fill in the form to sign up.</p></div>
        </section>
        <section class="auth-panel">
            <div class="auth-inner">
                <a class="back-link" href="Login.aspx">← Back to login</a>
                <h2>Sign Up</h2>
                <p class="muted">All fields are required.</p>
                <form id="form1" runat="server">
                    <div class="form-grid">
                        <div>
                            <asp:Label runat="server" AssociatedControlID="FirstName" Text="Name" CssClass="field-label" />
                            <asp:TextBox ID="FirstName" runat="server" CssClass="field" MaxLength="60" autocomplete="given-name" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="FirstName" ErrorMessage="Enter your name." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                        </div>
                        <div>
                            <asp:Label runat="server" AssociatedControlID="Surname" Text="Surname" CssClass="field-label" />
                            <asp:TextBox ID="Surname" runat="server" CssClass="field" MaxLength="60" autocomplete="family-name" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="Surname" ErrorMessage="Enter your surname." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                        </div>
                    </div>
                    <asp:Label runat="server" AssociatedControlID="Email" Text="Email address" CssClass="field-label" />
                    <asp:TextBox ID="Email" runat="server" TextMode="Email" CssClass="field" MaxLength="120" autocomplete="email" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Email" ErrorMessage="Enter an email." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="Email" ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]+$" ErrorMessage="Enter a valid email address." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                    <asp:Label runat="server" AssociatedControlID="Password" Text="Password (at least 8 characters)" CssClass="field-label" />
                    <asp:TextBox ID="Password" runat="server" TextMode="Password" CssClass="field" MaxLength="100" autocomplete="new-password" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Password" ErrorMessage="Enter a password." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="Password" ValidationExpression="^.{8,100}$" ErrorMessage="Use 8–100 characters." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                    <asp:Label runat="server" AssociatedControlID="ConfirmPassword" Text="Validate password" CssClass="field-label" />
                    <asp:TextBox ID="ConfirmPassword" runat="server" TextMode="Password" CssClass="field" MaxLength="100" autocomplete="new-password" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="ConfirmPassword" ErrorMessage="Confirm your password." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                    <asp:CompareValidator runat="server" ControlToValidate="ConfirmPassword" ControlToCompare="Password" ErrorMessage="Passwords do not match." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                    <div class="form-grid">
                        <div>
                            <asp:Label runat="server" AssociatedControlID="Gender" Text="Gender" CssClass="field-label" />
                            <asp:DropDownList ID="Gender" runat="server" CssClass="field">
                                <asp:ListItem Value="">Select gender</asp:ListItem>
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>
                                <asp:ListItem>Other</asp:ListItem>
                                <asp:ListItem>Prefer not to say</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="Gender" InitialValue="" ErrorMessage="Select an option." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                        </div>
                        <div>
                            <asp:Label runat="server" AssociatedControlID="BirthDate" Text="Date of birth" CssClass="field-label" />
                            <asp:TextBox ID="BirthDate" runat="server" TextMode="Date" CssClass="field" autocomplete="bday" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="BirthDate" ErrorMessage="Select your date of birth." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                            <asp:CustomValidator runat="server" ControlToValidate="BirthDate" OnServerValidate="BirthDate_Validate" ErrorMessage="Enter a valid past date of birth." CssClass="validation" Display="Dynamic" ValidationGroup="Register" />
                        </div>
                    </div>
                    <asp:Button ID="Register" runat="server" Text="Sign Up" CssClass="button primary wide" ValidationGroup="Register" OnClick="Register_Click" />
                    <p class="muted small">Sign-up is for demonstration purposes only. Account details are not saved.</p>
                </form>
            </div>
        </section>
    </main>
</body>
</html>
