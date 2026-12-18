<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="adminPage.aspx.cs" Inherits="WebApplication1.adminPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin console – Telecom</title>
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
            <span class="area">Admin console</span>
            <a class="topbar-link" href="Home%20Page.aspx">Switch user</a>
        </div>
    </header>
    <main class="page">
    <form id="form1" runat="server">
        <h1>Admin console</h1>
        <p class="lead">Reports and maintenance across every account, wallet, payment, shop and support ticket.</p>
        <div class="console">
            <section class="section" aria-labelledby="group-1">
                <h2 id="group-1"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Accounts and plans</h2>
                <div class="actions">
                    <a class="action" href="customer%20view.aspx"><span><strong>Customer accounts</strong><small>Every active account with its customer profile</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="account%20plans.aspx"><span><strong>Accounts and their plans</strong><small>Every account with the plans it subscribes to</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="accpda.aspx"><span><strong>Subscribers on a date</strong><small>Accounts that subscribed to a plan on a given date</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="totalusage.aspx"><span><strong>Usage since a date</strong><small>Total usage of an account on each of its plans</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="SMSOFFERS.aspx"><span><strong>SMS offers</strong><small>Exclusive SMS offers an account has earned</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="DeletePage.aspx"><span><strong>Remove plan benefits</strong><small>Unlink an account's benefits for one plan</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="updatepage.aspx"><span><strong>Recalculate points</strong><small>Update the points total of a mobile number</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                </div>
            </section>
            <section class="section" aria-labelledby="group-2">
                <h2 id="group-2"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Wallets and payments</h2>
                <div class="actions">
                    <a class="action" href="Wallet.aspx"><span><strong>Wallets</strong><small>Every wallet with its balance and owner</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="WalletLink.aspx"><span><strong>Wallet link check</strong><small>Whether a mobile number is linked to a wallet</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="paymenttrans.aspx"><span><strong>Payments</strong><small>Every payment with the account that made it</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="ACCPAYPOI.aspx"><span><strong>Payments and points</strong><small>An account's accepted payments last year and their points</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="numcash.aspx"><span><strong>Cashback per wallet</strong><small>Number of cashback transactions for each wallet</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="CASHWALL.aspx"><span><strong>Cashback for a plan</strong><small>Cashback a wallet received from one plan</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="avertrans.aspx"><span><strong>Average transfer</strong><small>Average amount a wallet sent over a period</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                </div>
            </section>
            <section class="section" aria-labelledby="group-3">
                <h2 id="group-3"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Shops and vouchers</h2>
                <div class="actions">
                    <a class="action" href="physicalVoucher.aspx"><span><strong>Store vouchers</strong><small>Physical stores and the vouchers redeemed there</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                    <a class="action" href="eshopvoucher.aspx"><span><strong>E-shop vouchers</strong><small>Online shops and the vouchers redeemed there</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                </div>
            </section>
            <section class="section" aria-labelledby="group-4">
                <h2 id="group-4"><span class="bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>Support</h2>
                <div class="actions">
                    <a class="action" href="resolved.aspx"><span><strong>Resolved tickets</strong><small>Every support ticket that has been resolved</small></span><svg class="chevron" viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg></a>
                </div>
            </section>
        </div>

        <div class="page-actions">
            <a class="button secondary" href="Home%20Page.aspx">Sign out</a>
        </div>
    </form>
    </main>
</body>
</html>
