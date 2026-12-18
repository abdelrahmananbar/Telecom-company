<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Paypay.aspx.cs" Inherits="WebApplication1.Paypay" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Top up your balance – Telecom</title>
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
        <h1>Top up your balance</h1>
        <p class="lead">Add credit to a mobile line.</p>
        <div class="panel">
            <div class="field">
                <label for="mobnom">Mobile number</label>
                <asp:TextBox ID="mobnom" runat="server" MaxLength="11" inputmode="numeric" placeholder="01XXXXXXXXX" CssClass="js-mobile" autocomplete="tel-national"></asp:TextBox>
            </div>
            <div class="field">
                <label for="aamount">Amount (EGP)</label>
                <asp:TextBox ID="aamount" runat="server" TextMode="Number" min="0" step="0.1"></asp:TextBox>
            </div>
            <div class="field">
                <label for="payment_method">Payment method</label>
                <asp:TextBox ID="payment_method" runat="server" list="payment-methods" autocomplete="off" placeholder="cash or credit"></asp:TextBox>
                <datalist id="payment-methods"><option value="cash"></option><option value="credit"></option></datalist>
            </div>
            <asp:Button ID="sendit" runat="server" OnClick="payplop" Text="Top up" />
        </div>
        <asp:Label ID="rechargeMessage" runat="server" Text="" CssClass="msg"></asp:Label>
        <div class="page-actions">
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Back to your account" CssClass="btn-back" formnovalidate="formnovalidate" />
        </div>
    </form>
    </main>
</body>
</html>
