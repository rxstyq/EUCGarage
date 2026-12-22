<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="EUCGarage.Login" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sign in | EUC Garage</title>
    <link href="Content/site.css" rel="stylesheet" />
</head>
<body class="auth-page">
    <main class="auth-layout">
        <section class="auth-image">
            <div class="brand"><span class="brand-mark">E</span> EUC<span>GARAGE</span></div>
            <div class="auth-image-copy"><p class="eyebrow">EUC GARAGE</p><h1>Welcome to EUC Garage.</h1><p>View the cars in our garage and check their details.</p></div>
        </section>
        <section class="auth-panel">
            <div class="auth-inner">
                <p class="eyebrow">LOGIN</p>
                <h2>Login</h2>
                <p class="muted">Enter your email and password.</p>
                <form id="form1" runat="server">
                    <asp:Panel ID="SuccessPanel" runat="server" Visible="false" CssClass="notice success" role="status">Sign-up successful! You can now sign in with a demo account.</asp:Panel>
                    <asp:Panel ID="DeniedPanel" runat="server" Visible="false" CssClass="notice error" role="alert">This page is restricted to administrators. Sign in with an admin account or return to the <a href="Home.aspx">dashboard</a>.</asp:Panel>
                    <asp:Label ID="EmailLabel" runat="server" AssociatedControlID="Email" Text="Email address" CssClass="field-label" />
                    <asp:TextBox ID="Email" runat="server" TextMode="Email" CssClass="field" placeholder="you@example.com" MaxLength="120" autocomplete="username" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Email" ErrorMessage="Enter your email." CssClass="validation" Display="Dynamic" ValidationGroup="Login" />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="Email" ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]+$" ErrorMessage="Enter a valid email address." CssClass="validation" Display="Dynamic" ValidationGroup="Login" />
                    <asp:Label runat="server" AssociatedControlID="Password" Text="Password" CssClass="field-label" />
                    <asp:TextBox ID="Password" runat="server" TextMode="Password" CssClass="field" placeholder="Your password" MaxLength="100" autocomplete="current-password" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Password" ErrorMessage="Enter your password." CssClass="validation" Display="Dynamic" ValidationGroup="Login" />
                    <asp:Label ID="LoginError" runat="server" CssClass="validation" role="alert" />
                    <asp:Button ID="SignIn" runat="server" Text="Sign in" CssClass="button primary wide" ValidationGroup="Login" OnClick="SignIn_Click" />
                    <p class="signup-line">New to EUC Garage? <asp:Button ID="SignUpButton" runat="server" Text="Sign Up" CssClass="button link-button" CausesValidation="false" formnovalidate="formnovalidate" OnClick="SignUpButton_Click" /></p>
                </form>
            </div>
        </section>
    </main>
</body>
</html>
