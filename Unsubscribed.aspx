<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Unsubscribed.aspx.cs" Inherits="WebApplication1.Unsubscribed" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Plans you are not subscribed to – Telecom</title>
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
        <h1>Plans you are not subscribed to</h1>
        <p class="lead">Service plans you could still add to your line.</p>
        <div class="panel">
            <div class="field">
                <asp:Label ID="lblMobileNumber" runat="server" Text="Mobile number" AssociatedControlID="txtMobileNumber"></asp:Label>
                <asp:TextBox ID="txtMobileNumber" runat="server" MaxLength="11" inputmode="numeric" placeholder="01XXXXXXXXX" CssClass="js-mobile" autocomplete="tel-national"></asp:TextBox>
            </div>
            <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Show plans" />
        </div>
        <asp:Label ID="Label1" runat="server" Text="" CssClass="msg"></asp:Label>
        <div class="table-wrap">
            <asp:GridView ID="gvUnsubscribedPlans" runat="server" AutoGenerateColumns="True" GridLines="None" EmptyDataRowStyle-CssClass="empty" EmptyDataText="Nothing matches these details." />
        </div>
        <div class="page-actions">
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Back to your account" CssClass="btn-back" formnovalidate="formnovalidate" />
        </div>
    </form>
    </main>
</body>
</html>
