<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="WebApplication1.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign in to your account – Telecom</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;600;700&amp;display=swap" rel="stylesheet" />
    <link rel="icon" href="Content/favicon.svg" type="image/svg+xml" />
    <link href="Content/site.css" rel="stylesheet" />
    <script src="Content/site.js" defer="defer"></script>
</head>
<body>
    <header class="topbar">
        <div class="topbar-inner">
            <a class="brand" href="Home%20Page.aspx"><svg width="22" height="18" viewBox="0 0 22 18" aria-hidden="true" focusable="false"><rect x="0" y="12" width="4" height="6" rx="1" fill="#F2B01E" /><rect x="6" y="8" width="4" height="10" rx="1" fill="#F2B01E" /><rect x="12" y="4" width="4" height="14" rx="1" fill="#F2B01E" /><rect x="18" y="0" width="4" height="18" rx="1" fill="#F2B01E" /></svg>Telecom</a>
            <span class="area">Customer portal</span>
            <a class="topbar-link" href="Home%20Page.aspx">Switch user</a>
        </div>
    </header>
    <main class="page">
    <form id="form1" runat="server">
        <div class="auth">
            <h1>Sign in to your account</h1>
            <p class="lead">Use the mobile number and password of your line.</p>
            <div class="panel">
                <div class="field">
                    <asp:Label ID="Label1" runat="server" AssociatedControlID="adminUser" Text="Mobile number"></asp:Label>
                    <asp:TextBox ID="adminUser" runat="server" CssClass="js-mobile" MaxLength="11" inputmode="numeric" placeholder="01XXXXXXXXX" autocomplete="username"></asp:TextBox>
                </div>
                <div class="field">
                    <asp:Label ID="Label2" runat="server" AssociatedControlID="adminPass" Text="Password"></asp:Label>
                    <asp:TextBox ID="adminPass" runat="server" TextMode="Password" autocomplete="current-password"></asp:TextBox>
                </div>
                <asp:Label ID="Label3" runat="server" Text="" CssClass="msg"></asp:Label>
                <asp:Button ID="adminSign" runat="server" OnClick="adminSign_Click" Text="Sign in" />
            </div>
            <asp:Button ID="Button1" runat="server" OnClick="btnReturn_Click" Text="Back to customer portal" CssClass="btn-link" />
        </div>
    </form>
    </main>
</body>
</html>
