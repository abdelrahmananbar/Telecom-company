<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="highestvouch.aspx.cs" Inherits="WebApplication1.highestvouch" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Voucher Details</title>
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
            <h1>Voucher Details</h1>

            <!-- Instruction Label -->
            <asp:Label runat="server" Text="Voucher ID with the highest value will be displayed below. Please enter your mobile number." CssClass="label-style"></asp:Label>

            <!-- Mobile Number Input -->
            <div class="form-group">
                <asp:TextBox ID="mobn" runat="server" CssClass="form-control" placeholder="Enter Mobile Number"></asp:TextBox>
            </div>

            <!-- Submit Button -->
            <div class="form-group">
                <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="btnClick_submit" CssClass="btn-submit" />
            </div>

            <!-- Error Message -->
            <asp:Label ID="lblError" runat="server" CssClass="error-label"></asp:Label>

            <!-- Grid to Display Voucher Details -->
            <div class="form-group">
                <asp:GridView ID="vouch" runat="server" CssClass="gridview-style"></asp:GridView>
            </div>

            <!-- Return to Home Page Button -->
            <asp:Button ID="Button2" runat="server" Text="Return to Home Page" OnClick="Button2_Click" CssClass="btn-back" />
        </div>
    </form>
    </main>
</body>
</html>
