<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerAction.aspx.cs" Inherits="WebApplication1.CustomerAction" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Choose Action</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;600;700&amp;display=swap" rel="stylesheet" />
    <link href="Content/site.css" rel="stylesheet" />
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
        <h1>Customer portal</h1>
        <p class="lead">Sign in to manage your line, or browse plans and shops without signing in.</p>
        <div class="doors">
            <section class="door">
                <h3>Your account</h3>
                <p>Usage, payments, wallet, vouchers, benefits and support tickets for your mobile number.</p>
                <asp:Button ID="btnLogin" runat="server" Text="Sign in" OnClick="btnLogin_Click" />
            </section>
            <section class="door">
                <h3>Browse</h3>
                <p>Every service plan on offer, and the shops where vouchers can be redeemed.</p>
                <div class="button-container">
                    <asp:Button ID="btnViewServices" runat="server" Text="View service plans" OnClick="btnViewServices_Click" />
                    <asp:Button ID="Button1" runat="server" CssClass="btn-secondary" Text="View shops" OnClick="Button1_Click" />
                </div>
            </section>
        </div>
        <div class="page-actions">
            <asp:Button ID="Button2" runat="server" CssClass="btn-back" Text="Back to start" OnClick="btnLogin2_Click" />
        </div>
    </form>
    </main>
</body>
</html>
