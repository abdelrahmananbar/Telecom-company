<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CASHWALL.aspx.cs" Inherits="WebApplication1.CASHWALL" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Insert Wallet and Plan ID</title>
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
            <span class="area">Admin console</span>
            <a class="topbar-link" href="Home%20Page.aspx">Switch user</a>
        </div>
    </header>
    <main class="page">
    <form id="form1" runat="server">
        <div class="container">
            <h1>Insert Wallet and Plan ID</h1>

            <!-- Wallet ID input -->
            <div class="form-group">
                <asp:Label ID="Label1" runat="server" Text="Please enter the wallet ID you want"></asp:Label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <!-- Plan ID input -->
            <div class="form-group">
                <asp:Label ID="Label2" runat="server" Text="Please enter the plan ID you want"></asp:Label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <!-- Insert button -->
            <div class="form-group">
                <asp:Button ID="Button1" runat="server" Text="Insert" OnClick="Button1_Click" CssClass="btn btn-primary" />
            </div>

            <!-- Result message -->
            <asp:Label ID="hello" runat="server" CssClass="result-label"></asp:Label>

            <!-- Return to home page button -->
            <div class="home-button">
                <asp:Button ID="Button2" runat="server" Text="Return to Home Page" OnClick="Button2_Click" CssClass="btn-back" />
            </div>
        </div>
    </form>
    </main>
</body>
</html>
