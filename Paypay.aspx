<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Paypay.aspx.cs" Inherits="WebApplication1.Paypay" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment</title>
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
        <div class="form-container">
            <!-- Page Title -->
            <h1>Payment Page</h1>
            <p class="lead">Top up the balance of a mobile line.</p>

            <!-- Mobile Number Input -->
            <p>
                <label for="mobnom">Enter Mobile Number:</label><br>
                <asp:TextBox ID="mobnom" runat="server" Placeholder="Enter Mobile Number"></asp:TextBox>
            </p>

            <!-- Amount Input -->
            <p>
                <label for="amount">Enter Amount:</label><br>
                <asp:TextBox ID="aamount" runat="server" Placeholder="Enter Amount"></asp:TextBox>
            </p>

            <!-- Payment Method Input -->
            <p>
                <label for="payment_method">Enter Payment Method:</label><br>
                <asp:TextBox ID="payment_method" runat="server" Placeholder="Enter Payment Method"></asp:TextBox>
            </p>

            <!-- Recharge Button -->
            <p>
                <asp:Button ID="sendit" runat="server" CssClass="button" OnClick="payplop" Text="Recharge" />
            </p>

            <!-- Success/Failure Message -->
            <asp:Label ID="rechargeMessage" runat="server" CssClass="message-label" Text=""></asp:Label>

            <!-- Return to Home Page Button -->
            <p>
                <asp:Button ID="Button1" runat="server" CssClass="btn-back" Text="Return to Home Page" OnClick="Button1_Click" />
            </p>
        </div>
    </form>
    </main>
</body>
</html>
