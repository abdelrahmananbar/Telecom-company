<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="clientHome.aspx.cs" Inherits="WebApplication1.clientHome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;600;700&amp;display=swap" rel="stylesheet" />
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
        <h1>Plans and usage</h1>
        <div>
            to see offered plans please click on Show Available plans<br />
            <asp:Button ID="AllPlans" runat="server" Text="Show Available plans" OnClick="AllPlans_Click" />
            <br />
            if u want to see total consumtions for a certain plan during a specific period please click on that button<br />
            <asp:Button ID="consumption" runat="server" Text="click here" />
            <br />
            if u want to see plans that ur not subscried you for a certain account please click on Unsubscribed<br />
            <asp:Button ID="unsub" runat="server" Text="Unsubscribed" />
            <br />
            if u want to see active plans for a specific account please click on Active<br />
            <asp:Button ID="Active" runat="server" Text="Active" />
            <br />
            if u want to see history of specific account please click on History of Transaction
            <br />
            <asp:Button ID="History" runat="server" Text="History of Transaction" />
            <br />
            <br />
            <br />
        </div>
    </form>
    </main>
</body>
</html>
