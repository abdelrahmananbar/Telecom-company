<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="accpda.aspx.cs" Inherits="WebApplication1.accpda" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Subscribers on a date – Telecom</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;600;700&amp;display=swap" rel="stylesheet" />
    <link rel="icon" href="Content/favicon.svg" type="image/svg+xml" />
    <link href="Content/site.css" rel="stylesheet" />
    <script src="Content/site.js" defer="defer"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</head>
<body>
    <header class="topbar">
        <div class="topbar-inner">
            <a class="brand" href="Home%20Page.aspx"><svg width="22" height="18" viewBox="0 0 22 18" aria-hidden="true" focusable="false"><rect x="0" y="12" width="4" height="6" rx="1" fill="#F2B01E" /><rect x="6" y="8" width="4" height="10" rx="1" fill="#F2B01E" /><rect x="12" y="4" width="4" height="14" rx="1" fill="#F2B01E" /><rect x="18" y="0" width="4" height="18" rx="1" fill="#F2B01E" /></svg>Telecom</a>
            <span class="area">Admin console</span>
            <a class="topbar-link" href="Home%20Page.aspx">Switch user</a>
        </div>
    </header>
    <main class="page">
    <form id="form1" runat="server">
        <nav class="crumbs" aria-label="Breadcrumb"><a href="adminPage.aspx">Admin console</a></nav>
        <h1>Subscribers on a date</h1>
        <asp:Label ID="Label3" runat="server" Text="Accounts that subscribed to a plan on a given date." CssClass="lead"></asp:Label>
        <div class="panel">
            <div class="field">
                <asp:Label ID="Label1" runat="server" Text="Plan ID" AssociatedControlID="mobo"></asp:Label>
                <asp:TextBox ID="mobo" runat="server" TextMode="Number" min="1" step="1"></asp:TextBox>
            </div>
            <div class="field">
                <asp:Label ID="Label2" runat="server" Text="Subscription date" AssociatedControlID="lolo"></asp:Label>
                <asp:TextBox ID="lolo" runat="server" TextMode="Date"></asp:TextBox>
            </div>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Search" />
        </div>
        <asp:Label ID="hello" runat="server" Text="" CssClass="msg"></asp:Label>
        <div class="table-wrap">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true" Visible="false" GridLines="None" EmptyDataRowStyle-CssClass="empty" EmptyDataText="Nothing matches these details.">
                </asp:GridView>
        </div>
        <div class="page-actions">
            <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Back to admin console" CssClass="btn-back" formnovalidate="formnovalidate" />
        </div>
    </form>
    </main>
</body>
</html>
