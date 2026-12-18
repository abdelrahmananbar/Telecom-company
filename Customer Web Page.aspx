<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Customer Web Page.aspx.cs" Inherits="WebApplication1.Customer_Web_Page" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Web Page</title>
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
        <h1>Your account</h1>
        <p class="lead">Choose what you want to see or do for your line.</p>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Plans and usage</h2>
                <div class="tiles">
                    <asp:Button runat="server" CssClass="tile" Text="Consumption for a plan" OnClick="Consumption_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Usage this month" OnClick="UsagePlanCurrentMonth_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Remaining plan amount" OnClick="RemainingPlanAmount_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Extra plan amount" OnClick="ExtraPlanAmount_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Plans you are not subscribed to" OnClick="UnsubscribedPlans_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Plans subscribed in the last 5 months" OnClick="SubscribedPlans5Months_Click" />
                </div>
            </section>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Payments and wallet</h2>
                <div class="tiles">
                    <asp:Button runat="server" CssClass="tile" Text="Renew a plan" OnClick="InitiatePlanPayment_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Top up your balance" OnClick="InitiateBalancePayment_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Wallet cashback from a payment" OnClick="PaymentWalletCashback_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Cashback in your wallet" OnClick="CashbackWalletCustomer_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Top successful payments" OnClick="TopSuccessfulPayments_Click" />
                </div>
            </section>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Rewards</h2>
                <div class="tiles">
                    <asp:Button runat="server" CssClass="tile" Text="Your highest-value voucher" OnClick="HighestVoucher_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="Redeem points for a voucher" OnClick="RedeemVoucherPoints_Click" />
                    <asp:Button runat="server" CssClass="tile" Text="All benefits" OnClick="AllBenefits_Click" />
                </div>
            </section>
            <section class="section">
                <h2><span class="bars"><i></i><i></i><i></i><i></i></span>Support</h2>
                <div class="tiles">
                    <asp:Button runat="server" CssClass="tile" Text="Open support tickets" OnClick="TicketAccountCustomer_Click" />
                </div>
            </section>
        <div class="page-actions">
            <asp:Button ID="Button1" runat="server" CssClass="btn-back" Text="Back to start" OnClick="Button1_Click" />
        </div>
    </form>
    </main>
</body>
</html>
