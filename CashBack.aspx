<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CashBack.aspx.cs" Inherits="WebApplication1.CashBack" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Cashback Wallet - Customer</title>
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
        <div>
            <h1>Cashback Wallet - Customer</h1>

            <!-- National ID Input -->
            <asp:Label ID="lblNationalID" runat="server" Text="National ID: " AssociatedControlID="txtNationalID"></asp:Label>
            <br />
            <asp:TextBox ID="txtNationalID" runat="server" Placeholder="Enter National ID"></asp:TextBox>
            <br />

            <!-- Submit Button -->
            <asp:Button ID="btnSubmit" runat="server" CssClass="aspNet-Button" Text="Get Cashback Details" OnClick="btnSubmit_Click" />
            <br />
            <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
            <br />

            <!-- Grid to Display Results -->
            <asp:GridView ID="gvCashbackWallet" runat="server" CssClass="grid-view" AutoGenerateColumns="True" />

            <!-- Return to Home Page Button -->
            <asp:Button ID="Button1" runat="server" Text="Return to Home Page" OnClick="Button1_Click" CssClass="btn-back" />
            <br />
        </div>
    </form>
    </main>
</body>
</html>
