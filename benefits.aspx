<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="benefits.aspx.cs" Inherits="WebApplication1.benefits" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Your benefits</title>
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
        <h1>Your benefits</h1>
        <div>
            <div class="gridview-container">
                <!-- Apply the custom style class to the Label -->
                <asp:Label ID="Label1" runat="server" Text="Benefits" CssClass="label-style"></asp:Label>
                <asp:GridView ID="sasa" runat="server" CssClass="gridview-style"></asp:GridView>
                <br />
                <br />
                <!-- Apply the custom button style -->
                <asp:Button ID="Button1" runat="server" Text="Return to Home Page" OnClick="Button1_Click" CssClass="btn-back" />
            </div>
        </div>
    </form>
    </main>
</body>
</html>
