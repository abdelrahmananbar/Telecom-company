<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RenewPlan.aspx.cs" Inherits="WebApplication1.RenewPlan" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Renew a plan – Telecom</title>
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
        <h1>Renew a plan</h1>
        <p class="lead">Pay for a plan. When the amount covers the price, the subscription becomes active; otherwise it goes on hold.</p>
        <div class="panel">
            <div class="field">
                <asp:Label ID="Label1" runat="server" Text="Mobile number" AssociatedControlID="TextBox1"></asp:Label>
                <asp:TextBox ID="TextBox1" runat="server" MaxLength="11" inputmode="numeric" placeholder="01XXXXXXXXX" CssClass="js-mobile" autocomplete="tel-national"></asp:TextBox>
            </div>
            <div class="field">
                <asp:Label ID="Label3" runat="server" Text="Plan ID" AssociatedControlID="TextBox3"></asp:Label>
                <asp:TextBox ID="TextBox3" runat="server" TextMode="Number" min="1" step="1"></asp:TextBox>
            </div>
            <div class="field">
                <asp:Label ID="Label2" runat="server" Text="Amount (EGP)" AssociatedControlID="TextBox2"></asp:Label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="Number" min="0" step="0.1"></asp:TextBox>
            </div>
            <div class="field" role="radiogroup" aria-labelledby="Label4">
                <asp:Label ID="Label4" runat="server" Text="Payment method" CssClass="field-label"></asp:Label>
                <asp:RadioButtonList ID="RadioButtonList1" runat="server" CssClass="choices" RepeatLayout="Flow" RepeatDirection="Horizontal">
                    <asp:ListItem Text="Cash" Value="cash" />
                    <asp:ListItem Text="Credit" Value="credit" />
                </asp:RadioButtonList>
            </div>
            <asp:Button ID="Button1" runat="server" OnClick="Button2click" Text="Renew plan" />
        </div>
        <asp:Label ID="Label5" runat="server" Text="" CssClass="msg"></asp:Label>
        <div class="page-actions">
            <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Back to your account" CssClass="btn-back" formnovalidate="formnovalidate" />
        </div>
    </form>
    </main>
</body>
</html>
