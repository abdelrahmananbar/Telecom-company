<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="adminPage.aspx.cs" Inherits="WebApplication1.adminPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Page</title>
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
        <h1>Admin console</h1>
        <p class="lead">Reports and maintenance tasks for the whole network. Each one runs a view, function or stored procedure in the database.</p>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Accounts and plans</h2>
                <div class="actions">
                <div class="action">
                    <asp:Label ID="Label1" runat="server" Text="All accounts with their customer profiles"></asp:Label>
                    <asp:Button ID="Button1" runat="server" Text="View" OnClick="Button1_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label4" runat="server" Text="All customer accounts with their subscribed plans"></asp:Label>
                    <asp:Button ID="Button4" runat="server" Text="View" OnClick="Button4_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label5" runat="server" Text="Accounts subscribed to a given plan on a given date"></asp:Label>
                    <asp:Button ID="Button5" runat="server" Text="Search" OnClick="Button5_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label6" runat="server" Text="Total usage of an account across all plans since a date"></asp:Label>
                    <asp:Button ID="Button6" runat="server" Text="Show" OnClick="Button6_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label8" runat="server" Text="All SMS offers for an account"></asp:Label>
                    <asp:Button ID="Button8" runat="server" Text="Show" OnClick="Button8_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label7" runat="server" Text="Delete the benefits of an account for a plan"></asp:Label>
                    <asp:Button ID="Button7" runat="server" Text="Delete" OnClick="Button7_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label17" runat="server" Text="Update the total earned points of a mobile number"></asp:Label>
                    <asp:Button ID="Button17" runat="server" Text="Update" OnClick="Button17_Click" />
                </div>
                </div>
            </section>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Wallets and payments</h2>
                <div class="actions">
                <div class="action">
                    <asp:Label ID="Label9" runat="server" Text="All wallets with their owners"></asp:Label>
                    <asp:Button ID="Button9" runat="server" Text="View" OnClick="Button9_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label16" runat="server" Text="Whether a mobile number is linked to a wallet"></asp:Label>
                    <asp:Button ID="Button16" runat="server" Text="Check" OnClick="Button16_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label11" runat="server" Text="All payment transactions with the accounts that made them"></asp:Label>
                    <asp:Button ID="Button11" runat="server" Text="View" OnClick="Button11_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label13" runat="server" Text="Accepted payments by an account in the last year, with the points they earned"></asp:Label>
                    <asp:Button ID="Button13" runat="server" Text="Show" OnClick="Button13_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label12" runat="server" Text="Number of cashback transactions per wallet"></asp:Label>
                    <asp:Button ID="Button12" runat="server" Text="View" OnClick="Button12_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label14" runat="server" Text="Cashback returned to a wallet for a given plan"></asp:Label>
                    <asp:Button ID="Button14" runat="server" Text="Show" OnClick="Button14_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label15" runat="server" Text="Average amount a wallet sent over a period"></asp:Label>
                    <asp:Button ID="Button15" runat="server" Text="Show" OnClick="Button15_Click" />
                </div>
                </div>
            </section>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Shops and vouchers</h2>
                <div class="actions">
                <div class="action">
                    <asp:Label ID="Label2" runat="server" Text="Physical stores and the vouchers redeemed there"></asp:Label>
                    <asp:Button ID="Button2" runat="server" Text="View" OnClick="Button2_Click" />
                </div>
                <div class="action">
                    <asp:Label ID="Label10" runat="server" Text="E-shops with the IDs and values of their redeemed vouchers"></asp:Label>
                    <asp:Button ID="Button10" runat="server" Text="View" OnClick="Button10_Click" />
                </div>
                </div>
            </section>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Support</h2>
                <div class="actions">
                <div class="action">
                    <asp:Label ID="Label3" runat="server" Text="Details of all resolved support tickets"></asp:Label>
                    <asp:Button ID="Button3" runat="server" Text="View" OnClick="Button3_Click" />
                </div>
                </div>
            </section>
        <div class="page-actions">
            <asp:Button ID="Button18" runat="server" CssClass="btn-back" Text="Back to start" OnClick="Button18_Click" />
        </div>
    </form>
    </main>
</body>
</html>
