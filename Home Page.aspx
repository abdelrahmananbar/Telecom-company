<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home Page.aspx.cs" Inherits="WebApplication1.Home_Page" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Telecom</title>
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
        </div>
    </header>
    <main class="page">
    <form id="form1" runat="server">
        <div class="welcome">
            <h1>Your line, your plans, your wallet.</h1>
            <p class="lead">Check usage, pay for plans, collect cashback and redeem vouchers. Operator staff can review every account from the admin console.</p>
        </div>
        <div class="doors">
            <section class="door">
                <h2>Customer</h2>
                <p>Check usage and plans, pay for your line, manage your wallet and redeem voucher points.</p>
                <div class="door-actions"><a class="button" href="CustomerAction.aspx">Continue as a customer</a></div>
            </section>
            <section class="door">
                <h2>Administrator</h2>
                <p>Review accounts, plans, shops, support tickets, wallets and payment reports.</p>
                <div class="door-actions"><a class="button secondary" href="adminLogin.aspx">Sign in as an admin</a></div>
            </section>
        </div>
    </form>
    </main>
</body>
</html>
