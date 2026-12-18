<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Consumption.aspx.cs" Inherits="WebApplication1.Consumption" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Consumption for a plan – Telecom</title>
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
        <h1>Consumption for a plan</h1>
        <p class="lead">Total data, minutes and SMS used on a plan between two dates.</p>
        <div class="panel">
            <div class="field">
                <asp:Label ID="lblPlanName" runat="server" Text="Plan name" AssociatedControlID="txtPlanName"></asp:Label>
                <asp:TextBox ID="txtPlanName" runat="server"></asp:TextBox>
                <p class="hint">Use the plan name exactly as it appears in <a href="DisplayAllServices.aspx">Service plans</a>.</p>
            </div>
            <div class="field">
                <asp:Label ID="lblStartDate" runat="server" Text="From" AssociatedControlID="txtStartDate"></asp:Label>
                <asp:TextBox ID="txtStartDate" runat="server" TextMode="Date"></asp:TextBox>
            </div>
            <div class="field">
                <asp:Label ID="lblEndDate" runat="server" Text="To" AssociatedControlID="txtEndDate"></asp:Label>
                <asp:TextBox ID="txtEndDate" runat="server" TextMode="Date"></asp:TextBox>
            </div>
            <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Show consumption" />
        </div>
        <asp:Label ID="Label1" runat="server" Text="" CssClass="msg"></asp:Label>
        <div class="table-wrap">
            <asp:GridView ID="gvConsumption" runat="server" AutoGenerateColumns="True" GridLines="None" EmptyDataRowStyle-CssClass="empty" EmptyDataText="Nothing matches these details." />
        </div>
        <div class="page-actions">
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click1" Text="Back to your account" CssClass="btn-back" formnovalidate="formnovalidate" />
        </div>
    </form>
    </main>
</body>
</html>
