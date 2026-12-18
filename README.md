# Telecom

A mobile operator's customer and admin portal, built on a **Microsoft SQL Server (MSSQL)** database designed from scratch. Customers check usage, renew plans, top up, collect cashback and redeem vouchers. Admins look across every account, wallet, payment, shop and support ticket.

This was a team project for a university databases course. It ran in three milestones:

1. **Conceptual and logical design:** an EERD of the telecom domain, mapped to a relational schema.
2. **Implementation in T‑SQL on MSSQL:** tables, constraints, views, functions and stored procedures.
3. **A web front end:** an ASP.NET Web Forms app where every screen calls one of those database objects.

**Stack:** C# · ASP.NET Web Forms (.NET Framework 4.8) · Microsoft SQL Server (MSSQL) · T‑SQL

![Customer dashboard](docs/screenshots/customer-dashboard.png)

## Contents

- [Features](#features)
- [Interface](#interface)
- [Database design](#database-design)
- [How the app uses the database](#how-the-app-uses-the-database)
- [Running it locally](#running-it-locally)
- [Project structure](#project-structure)
- [Screenshots](#screenshots)

## Features

**Customers** sign in with their mobile number and password. After that they can:

- See consumption for a plan in a date range, usage this month, and the remaining or extra amount on a plan.
- List plans they are not subscribed to, and plans they subscribed to in the last 5 months.
- Renew a plan, which also sets the subscription to active or on hold depending on the amount paid.
- Top up their balance.
- Turn a payment into wallet cashback (10% of the amount), and see the cashback already in the wallet.
- See all active benefits.
- Find their highest-value voucher and redeem points for a voucher.
- Count their unresolved support tickets.

Service plans and shops can be browsed without signing in.

**Admins** can:

- View all active accounts with their profiles, and every account with the plans it subscribes to.
- Search accounts subscribed to a plan on a given date.
- View usage per plan, SMS offers and payment points for an account.
- Remove an account's benefits for a plan.
- Recalculate an account's total points.
- View wallets and their owners, cashback counts per wallet, average transfer amounts and whether a number is linked to a wallet.
- View vouchers redeemed at e‑shops and at physical stores.
- View resolved tickets.

## Interface

Every screen follows the same pattern, so a page learned once is learned everywhere:

- **Two hubs.** The customer dashboard groups its 15 features into Plans and usage, Payments and wallet, Rewards, and Support. The admin console lists 17 reports and actions the same way. Every entry is a plain link with a short description.
- **One feature layout.** Each page has a breadcrumb back to its hub, a title and one sentence on what the page does. The inputs sit in a single form card, with the result or message underneath.
- **Inputs that fit the data.** Dates use the browser's date picker. IDs and amounts use number fields. Mobile numbers are limited to 11 digits and bring up the numeric keypad on phones. The payment method suggests `cash` or `credit`, the two values the database accepts.
- **Mobile number filled in.** The number used to sign in is kept for the browser tab and filled into later customer forms. Signing out clears it.
- **Readable results.** Result tables turn database column names such as `mobileNo` and `data_consumption` into "Mobile number" and "Data consumption", right‑align numbers, and drop the midnight time from dates. An empty result says so instead of showing nothing.
- **Clear outcomes.** Every message says what happened or what to fix, such as "Enter an 11‑digit mobile number." Confirmations appear in a teal box and errors in a red one. The button that removes data is red.
- **Responsive and accessible.** Layouts collapse to one column on phones. Every field has a label, keyboard focus is always visible, and motion is turned off for people who prefer reduced motion.

## Database design

### EERD

![EERD of the telecom domain](docs/eerd.png)

The model is built around four ideas:

- **People and lines:** a **Profile** (identified by national ID) owns one or more **Accounts** (identified by mobile number) and is linked to a **Wallet**.
- **Plans and money:** an Account subscribes to **Service Plans**, with a status and date on the relationship. Usage is tracked per plan, and **Payments** pay for plans, recording any remaining or extra amount.
- **Rewards:** plans provide **Benefits**, a disjoint specialization into **Points group**, **Cashback** and **Exclusive offers**. Accounts redeem **Vouchers** at **Shops**, a disjoint specialization into **Physical** and **E‑shop**.
- **Support:** **Technical support ticket** is a weak entity raised by an Account.

### From EERD to tables

The milestone 1 mapping turned the diagram into relations. These are the main mapping decisions, as implemented in [`database/telecom.sql`](database/telecom.sql):

| EERD construct | How it was mapped |
|---|---|
| Profile ⟶ Account (1:N "owns") | `customer_account.nationalID` is a foreign key to `customer_profile` |
| Account ⟷ Service Plan (M:N "subscribes to", with status and date) | A separate `Subscription` table with the composite key `(mobileNo, planID)` that carries the relationship's attributes |
| Payment "pays for" Plan, with remaining and extra amount | A `process_payment` table whose `remaining_amount` and `extra_amount` are **computed columns**, calculated by scalar functions from the payment and the plan price |
| Wallet "transfer" (recursive M:N) | `transfer_money(walletID1, walletID2, transfer_id)` with two foreign keys into `Wallet` |
| Disjoint specialization of Shop | `Physical_shop` and `E_shop` share `shopID` as both primary key and foreign key to `shop` |
| Disjoint specialization of Benefit | `Points_group`, `Cashback` and `Exclusive_offer` each have their own id plus `benefitID`, keyed on both |
| Plan "provides" Benefit (M:N) | `plan_provides_benefits(planID, benefitid)` |
| Weak entity Technical support ticket | The composite key `(ticketID, mobileNo)` includes the owner's key |

Domain rules are enforced with `CHECK` constraints. For example, the account type must be postpaid, prepaid or pay‑as‑you‑go. Payment status must be successful, pending or rejected. A ticket's status must be Open, In progress or Resolved.

### Relational schema

<details>
<summary>All 19 tables (PK <u>underlined</u> in the diagram, listed first here)</summary>

| Table | Columns |
|---|---|
| `customer_profile` | **nationalID**, first_name, last_name, email, address, date_of_birth |
| `customer_account` | **mobileNo**, pass, balance, account_type, start_date, status, points, nationalID → customer_profile |
| `Service_plan` | **planID**, name, price, SMS_offered, minutes_offered, data_offered, description |
| `Subscription` | **mobileNo → customer_account, planID → Service_plan**, subscription_date, status |
| `Plan_Usage` | **usageID**, start_date, end_date, data_consumption, minutes_used, SMS_sent, mobileNo, planID |
| `Payment` | **paymentID**, amount, date_of_payment, payment_method, status, mobileNo |
| `process_payment` | **paymentID** → Payment, planID → Service_plan, remaining_amount *(computed)*, extra_amount *(computed)* |
| `Wallet` | **walletID**, current_balance, currency, last_modified_date, nationalID, mobileNo |
| `transfer_money` | **walletID1, walletID2, transfer_id**, amount, transfer_date |
| `Benefits` | **benefitID**, description, validity_date, status, mobileNo |
| `Points_group` | **pointId, benefitID**, pointsAmount, paymentId → Payment |
| `Exclusive_offer` | **offerID, benefitID**, internet_offered, SMS_offered, minutes_offered |
| `Cashback` | **cashbackID, benefitID**, walletID → Wallet, amount, credit_date |
| `plan_provides_benefits` | **benefitid, planID** |
| `shop` | **shopID**, name, Category |
| `Physical_shop` | **shopID** → shop, address, working_hours |
| `E_shop` | **shopID** → shop, URL, rating |
| `Voucher` | **voucherID**, value, expiry_date, points, mobileNo, redeem_date, shopid → shop |
| `Technical_support_ticket` | **ticketID, mobileNo**, issue_description, priority_level, status |

</details>

### Database objects

The script creates **10 views, 15 functions and 13 stored procedures**. The choice between them follows what each one returns:

- **Views** for fixed reports with no input, such as `allCustomerAccounts`, `CustomerWallet` and `E_shopVouchers`.
- **Table‑valued functions** for parameterized reads that the app filters or joins on, such as `Consumption(@plan, @start, @end)` and `Usage_Plan_CurrentMonth(@mobile)`.
- **Scalar functions** for single answers, such as `AccountLoginValidation(@mobile, @pass)` returning a bit and `Remaining_plan_amount(@mobile, @plan)`.
- **Stored procedures** for anything that writes. For example, `Initiate_plan_payment` inserts a payment, links it to the plan, and then activates or holds the subscription. `Redeem_voucher_points` checks the balance and expiry before it assigns the voucher and deducts points.

## How the app uses the database

Each page builds a parameterized `SqlCommand` (no string‑concatenated SQL) against one database object and binds the result to a `GridView` or a label.

| Page | Database object | Who |
|---|---|---|
| `login.aspx` | `AccountLoginValidation` | Customer |
| `Consumption.aspx` | `Consumption` | Customer |
| `UsagePlanMonth.aspx` | `Usage_Plan_CurrentMonth` | Customer |
| `remamount.aspx` / `extraamount.aspx` | `Remaining_plan_amount` / `Extra_plan_amount` | Customer |
| `Unsubscribed.aspx` | `Unsubscribed_Plans` | Customer |
| `allServicePlans.aspx` | `Subscribed_plans_5_Months` | Customer |
| `RenewPlan.aspx` | `Initiate_plan_payment` | Customer |
| `Paypay.aspx` | Balance top‑up (payment insert and balance update) | Customer |
| `anbarandfriends.aspx` | `Payment_wallet_cashback` | Customer |
| `CashBack.aspx` | `Cashback_Wallet_Customer` | Customer |
| `top10su.aspx` | `Top_Successful_Payments` | Customer |
| `highestvouch.aspx` / `redeem.aspx` | `Account_Highest_Voucher` / `Redeem_voucher_points` | Customer |
| `tecktik.aspx` | `Ticket_Account_Customer` | Customer |
| `benefits.aspx` | `allBenefits` | Customer |
| `DisplayAllServices.aspx` / `Shops.aspx` | `allServicePlans` / `allShops` | Anyone |
| `customer view.aspx` / `account plans.aspx` | `allCustomerAccounts` / `Account_Plan` | Admin |
| `accpda.aspx` / `totalusage.aspx` | `Account_Plan_date` / `Account_Usage_Plan` | Admin |
| `DeletePage.aspx` / `SMSOFFERS.aspx` | `Benefits_Account` / `Account_SMS_Offers` | Admin |
| `ACCPAYPOI.aspx` / `updatepage.aspx` | `Account_Payment_Points` / `Total_Points_Account` | Admin |
| `Wallet.aspx` / `numcash.aspx` | `CustomerWallet` / `Num_of_cashback` | Admin |
| `CASHWALL.aspx` / `avertrans.aspx` / `WalletLink.aspx` | `Wallet_Cashback_Amount` / `Wallet_Transfer_Amount` / `Wallet_MobileNo` | Admin |
| `paymenttrans.aspx` / `resolved.aspx` | `AccountPayments` / `allResolvedTickets` | Admin |
| `eshopvoucher.aspx` / `physicalVoucher.aspx` | `E_shopVouchers` / `PhysicalStoreVouchers` | Admin |

## Running it locally

**Requirements:** Windows and Visual Studio 2019 or later with the *ASP.NET and web development* workload. The workload includes .NET Framework 4.8 and SQL Server Express LocalDB, the local edition of Microsoft SQL Server. Any other MSSQL instance works too.

1. Create the database. In Visual Studio, open **SQL Server Object Explorer** and connect to `(localdb)\MSSQLLocalDB`. Then run [`database/telecom.sql`](database/telecom.sql). It creates the `Milestone2DB_24` database with all tables, views, functions and procedures.
   ```powershell
   # or from a terminal
   sqlcmd -S "(localdb)\MSSQLLocalDB" -i database\telecom.sql
   sqlcmd -S "(localdb)\MSSQLLocalDB" -i database\sample-data.sql
   ```
2. Load the sample data from [`database/sample-data.sql`](database/sample-data.sql) the same way. It adds 5 customers with their plans, usage, payments, wallets, benefits, vouchers and tickets. Its dates are relative to today, so the monthly reports always have rows.
3. Open `WebApplication1.csproj` in Visual Studio and run it with **F5**. NuGet restores the packages, and the app starts on `Home Page.aspx` in IIS Express.

| Sign in as | Username | Password |
|---|---|---|
| Customer | `01012345678` (any sample number works) | `demo123` |
| Admin | `123` | `123` |

Both scripts were tested on SQL Server 2022: the schema builds, the sample data loads, and every view, function and procedure the pages call returns rows.

To use another MSSQL instance, change `MyDatabaseConnection` in [`Web.config`](Web.config).

## Project structure

```
├── Home Page.aspx            entry point: choose customer or admin
├── CustomerAction.aspx       customer portal: sign in or browse
├── Customer Web Page.aspx    signed-in customer dashboard
├── adminLogin.aspx           admin sign-in
├── adminPage.aspx            admin console
├── *.aspx / *.aspx.cs        one page per feature, each with its code-behind
├── Content/site.css          shared stylesheet for every page
├── Content/site.js           mobile number fill-in and result table formatting
├── database/telecom.sql      full database script (milestone 2)
├── database/sample-data.sql  made-up customers, plans and payments to try the app
├── docs/                     EERD and screenshots
└── Web.config                connection string and runtime settings
```

The look comes from one stylesheet, [`Content/site.css`](Content/site.css), which sets colors, type and spacing as CSS variables and styles the markup ASP.NET generates (GridView tables, RadioButtonLists, labels). The pages keep their server controls, IDs and event handlers. Hub pages that only navigated now use plain links instead of postback buttons.

## Screenshots

These were rendered from the pages' markup with the real stylesheet and script. The table rows and form values are sample data.

| Start | Customer sign‑in |
|---|---|
| ![Start page](docs/screenshots/home.png) | ![Customer sign-in](docs/screenshots/sign-in.png) |

| Renew a plan | Top successful payments |
|---|---|
| ![Renew a plan, with a confirmation](docs/screenshots/renew-plan.png) | ![Top successful payments](docs/screenshots/top-payments.png) |

| Admin console | Service plans |
|---|---|
| ![Admin console](docs/screenshots/admin-console.png) | ![Service plans](docs/screenshots/service-plans.png) |

![Wallets and their owners](docs/screenshots/wallets.png)

On a phone:

![Dashboard, top-up form and admin console at phone width](docs/screenshots/mobile.png)

## Tech stack

- **Database:** Microsoft SQL Server (MSSQL), T‑SQL views, functions, stored procedures and computed columns. Runs on LocalDB for development.
- **Back end:** C# on ASP.NET Web Forms, .NET Framework 4.8, ADO.NET (`SqlConnection`, `SqlCommand`, `SqlDataAdapter`).
- **Front end:** Server‑rendered HTML with one CSS file and a small vanilla JavaScript file. No frameworks.
