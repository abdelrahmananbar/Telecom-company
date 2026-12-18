<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="anbarandfriends.aspx.cs" Inherits="WebApplication1.anbarandfriends" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Wallet cashback from a payment – Telecom</title>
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
        <nav class="crumbs" aria-label="Breadcrumb"><a href="Customer%20Web%20Page.aspx">Your account</a></nav>
        <h1>Wallet cashback from a payment</h1>
        <p class="lead">Credit 10% of a successful payment to your wallet as cashback.</p>
        <div class="panel">
            <div class="field">
                <label for="mobdepp">Mobile number</label>
                <asp:TextBox ID="mobdepp" runat="server" MaxLength="11" inputmode="numeric" placeholder="01XXXXXXXXX" CssClass="js-mobile" autocomplete="tel-national"></asp:TextBox>
            </div>
            <div class="field">
                <label for="payid">Payment ID</label>
                <asp:TextBox ID="payid" runat="server" TextMode="Number" min="1" step="1"></asp:TextBox>
            </div>
            <div class="field">
                <label for="befid">Benefit ID</label>
                <asp:TextBox ID="befid" runat="server" TextMode="Number" min="1" step="1"></asp:TextBox>
            </div>
            <asp:Button ID="count" runat="server" OnClick="county" Text="Get cashback" />
        </div>
        <asp:Label ID="result" runat="server" Text="" CssClass="msg"></asp:Label>
        <div class="page-actions">
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Back to your account" CssClass="btn-back" formnovalidate="formnovalidate" />
        </div>
    </form>
    </main>
</body>
</html>
