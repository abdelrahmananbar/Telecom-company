<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="accpda.aspx.cs" Inherits="WebApplication1.accpda" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Accounts of a Specified Plan</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;600;700&amp;display=swap" rel="stylesheet" />
    <link href="Content/site.css" rel="stylesheet" />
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
        <div class="container">
            <h1>Accounts of a Specified Plan</h1>
            <asp:Label ID="Label3" runat="server" Text="Accounts of Specified Plan"></asp:Label>

            <!-- Plan ID Input -->
            <div class="form-group">
                <asp:Label ID="Label1" runat="server" Text="What plan ID do you want?" AssociatedControlID="mobo"></asp:Label>
                <asp:TextBox ID="mobo" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <!-- Subscription Date Input -->
            <div class="form-group">
                <asp:Label ID="Label2" runat="server" Text="What is your subscription date (MM/DD/YYYY)?" AssociatedControlID="lolo"></asp:Label>
                <asp:TextBox ID="lolo" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <!-- Submit Button -->
            <div class="button-container">
                <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" />
            </div>

            <!-- Error or Success Message -->
            <asp:Label ID="hello" runat="server" Text=""></asp:Label>

            <!-- GridView for Displaying Data -->
            <div class="grid-container">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true" EmptyDataText="No results found." CssClass="table table-striped" Visible="false">
                </asp:GridView>
            </div>

            <!-- Return to Home Page Button -->
            <div class="button-container">
                <asp:Button ID="Button2" runat="server" Text="Return to Home Page" OnClick="Button2_Click" CssClass="btn-back" />
            </div>
        </div>
    </form>
    </main>
</body>
</html>
