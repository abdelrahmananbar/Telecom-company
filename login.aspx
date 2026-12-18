<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="WebApplication1.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Login</title>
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
        <div class="container">
            <h1>Customer Login</h1>

            <!-- Admin UserName Input -->
            <div class="form-group">
                <asp:Label ID="Label1" runat="server" Text="Customer Username:" AssociatedControlID="adminUser"></asp:Label>
                <asp:TextBox ID="adminUser" runat="server"></asp:TextBox>
            </div>

            <!-- Admin Password Input -->
            <div class="form-group">
                <asp:Label ID="Label2" runat="server" Text="Customer Password:" AssociatedControlID="adminPass"></asp:Label>
                <asp:TextBox ID="adminPass" runat="server" TextMode="Password"></asp:TextBox>
                <asp:Label ID="Label3" runat="server" Text=""></asp:Label>
            </div>

            <!-- Sign In Button -->
            <asp:Button ID="adminSign" runat="server" Text="Sign In" CssClass="btn" OnClick="adminSign_Click" />
            <br />
            
            <!-- Return to Previous Page Button -->
            <asp:Button ID="Button1" runat="server" Text="Return to Previous Page" CssClass="btn-back" OnClick="btnReturn_Click" />
        </div>
    </form>
    </main>
</body>
</html>
