<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Customer Web Page.aspx.cs" Inherits="WebApplication1.Customer_Web_Page" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Your account – Telecom</title>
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
        <h1>Your account</h1>
        <p class="lead">Choose what you want to see or do for your line.</p>

        <section class="section" aria-labelledby="group-1">
            <h2 id="group-1"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Plans and usage</h2>
            <div class="tiles">
                <a class="tile" href="Consumption.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M4 20h16"/><path d="M7 16v-5"/><path d="M12 16V6"/><path d="M17 16v-8"/></svg><strong>Consumption for a plan</strong><small>Data, minutes and SMS used between two dates</small></a>
                <a class="tile" href="UsagePlanMonth.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="5" width="16" height="15" rx="2"/><path d="M4 10h16M9 3v4M15 3v4"/></svg><strong>Usage this month</strong><small>What your active plans have used so far</small></a>
                <a class="tile" href="remamount.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M4.5 17a8 8 0 1 1 15 0"/><path d="M12 17l3.5-4.5"/></svg><strong>Remaining plan amount</strong><small>What is still due on a plan</small></a>
                <a class="tile" href="extraamount.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="8"/><path d="M12 8.5v7M8.5 12h7"/></svg><strong>Extra plan amount</strong><small>What you paid above a plan's price</small></a>
                <a class="tile" href="Unsubscribed.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M9 7h11M9 12h11M9 17h7"/><circle cx="5" cy="7" r="1"/><circle cx="5" cy="12" r="1"/><circle cx="5" cy="17" r="1"/></svg><strong>Plans you are not subscribed to</strong><small>Plans you could still add</small></a>
                <a class="tile" href="allServicePlans.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M4 12a8 8 0 1 0 2.3-5.6"/><path d="M4 4v4h4"/><path d="M12 8v4l3 2"/></svg><strong>Plans from the last 5 months</strong><small>Plans you subscribed to recently</small></a>
            </div>
        </section>

        <section class="section" aria-labelledby="group-2">
            <h2 id="group-2"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Payments and wallet</h2>
            <div class="tiles">
                <a class="tile" href="RenewPlan.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M19.5 9A8 8 0 0 0 5 7.5"/><path d="M4.5 15A8 8 0 0 0 19 16.5"/><path d="M5 3.5v4h4"/><path d="M19 20.5v-4h-4"/></svg><strong>Renew a plan</strong><small>Pay for a plan to keep it active</small></a>
                <a class="tile" href="Paypay.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><rect x="7" y="3" width="10" height="18" rx="2"/><path d="M12 9v6M9 12h6"/></svg><strong>Top up your balance</strong><small>Add credit to your line</small></a>
                <a class="tile" href="anbarandfriends.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="8"/><path d="M9 15l6-6"/><circle cx="9.5" cy="9.5" r="1"/><circle cx="14.5" cy="14.5" r="1"/></svg><strong>Wallet cashback from a payment</strong><small>Get 10% of a payment back</small></a>
                <a class="tile" href="CashBack.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M5 8V7a2 2 0 0 1 2-2h10v3"/><rect x="4" y="8" width="16" height="12" rx="2"/><path d="M15.5 14h1"/></svg><strong>Cashback in your wallet</strong><small>Every cashback credited so far</small></a>
                <a class="tile" href="top10su.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M4 17l5-5 4 4 7-7"/><path d="M15 9h5v5"/></svg><strong>Top successful payments</strong><small>Your ten largest payments</small></a>
            </div>
        </section>

        <section class="section" aria-labelledby="group-3">
            <h2 id="group-3"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Rewards</h2>
            <div class="tiles">
                <a class="tile" href="highestvouch.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M4 7h16v3a2 2 0 0 0 0 4v3H4v-3a2 2 0 0 0 0-4z"/><path d="M14 7v2M14 11v2M14 15v2"/></svg><strong>Your highest-value voucher</strong><small>The voucher worth the most on your line</small></a>
                <a class="tile" href="redeem.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="10" width="16" height="10" rx="1"/><path d="M3 10h18M12 10v10"/><path d="M12 10C11 6 7 5.5 7.5 8S12 10 12 10zM12 10c1-4 5-4.5 4.5-2S12 10 12 10z"/></svg><strong>Redeem a voucher</strong><small>Spend your points on a voucher</small></a>
                <a class="tile" href="benefits.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><path d="M12 4l2.4 5 5.4.7-4 3.7 1 5.4-4.8-2.6-4.8 2.6 1-5.4-4-3.7 5.4-.7z"/></svg><strong>Active benefits</strong><small>Benefits that are active right now</small></a>
            </div>
        </section>

        <section class="section" aria-labelledby="group-4">
            <h2 id="group-4"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Support</h2>
            <div class="tiles">
                <a class="tile" href="tecktik.aspx"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="8"/><circle cx="12" cy="12" r="3"/><path d="M6.3 6.3l3.6 3.6M14.1 14.1l3.6 3.6M17.7 6.3l-3.6 3.6M9.9 14.1l-3.6 3.6"/></svg><strong>Open support tickets</strong><small>How many of your tickets are still open</small></a>
            </div>
        </section>

        <div class="page-actions">
            <a class="button secondary" href="Home%20Page.aspx" data-sign-out="">Sign out</a>
        </div>
    </form>
    </main>
</body>
</html>
