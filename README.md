# Telecom

A mobile operator's customer and admin portal, built on a SQL Server database designed from scratch. Customers check usage, renew plans, top up, collect cashback and redeem vouchers. Admins look across every account, wallet, payment, shop and support ticket.

This was a team project for a university databases course. It ran in three milestones:

1. **Conceptual and logical design:** an EERD of the telecom domain, mapped to a relational schema.
2. **Implementation in T‑SQL:** tables, constraints, views, functions and stored procedures.
3. **A web front end:** an ASP.NET Web Forms app where every screen calls one of those database objects.

![Customer dashboard](docs/screenshots/customer-dashboard.png)

## Contents

- [Features](#features)
- [Database design](#database-design)
- [How the app uses the database](#how-the-app-uses-the-database)
- [Running it locally](#running-it-locally)
- [Project structure](#project-structure)
- [Screenshots](#screenshots)
- [Known limitations](#known-limitations)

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
| `offferdplans.aspx` / `Shops.aspx` | `allServicePlans` / `allShops` | Anyone |
| `customer view.aspx` / `account plans.aspx` | `allCustomerAccounts` / `Account_Plan` | Admin |
| `accpda.aspx` / `totalusage.aspx` | `Account_Plan_date` / `Account_Usage_Plan` | Admin |
| `DeletePage.aspx` / `SMSOFFERS.aspx` | `Benefits_Account` / `Account_SMS_Offers` | Admin |
| `ACCPAYPOI.aspx` / `updatepage.aspx` | `Account_Payment_Points` / `Total_Points_Account` | Admin |
| `Wallet.aspx` / `numcash.aspx` | `CustomerWallet` / `Num_of_cashback` | Admin |
| `CASHWALL.aspx` / `avertrans.aspx` / `WalletLink.aspx` | `Wallet_Cashback_Amount` / `Wallet_Transfer_Amount` / `Wallet_MobileNo` | Admin |
| `paymenttrans.aspx` / `resolved.aspx` | `AccountPayments` / `allResolvedTickets` | Admin |
| `eshopvoucher.aspx` / `physicalVoucher.aspx` | `E_shopVouchers` / `PhysicalStoreVouchers` | Admin |

## Running it locally

**Requirements:** Windows, Visual Studio 2019 or later with the *ASP.NET and web development* workload (includes .NET Framework 4.8 and SQL Server Express LocalDB).

1. Create the database. In Visual Studio, open **SQL Server Object Explorer** and connect to `(localdb)\MSSQLLocalDB`. Then run [`database/telecom.sql`](database/telecom.sql). It creates the `Milestone2DB_24` database with all tables, views, functions and procedures.
   ```powershell
   # or from a terminal
   sqlcmd -S "(localdb)\MSSQLLocalDB" -i database\telecom.sql
   ```
2. Add some data. The script creates the schema only, so insert a few profiles, accounts, plans and subscriptions before signing in as a customer.
3. Open `WebApplication1.csproj` in Visual Studio and run it with **F5**. NuGet restores the packages, and the app starts on `Home Page.aspx` in IIS Express.

To use another SQL Server instance, change `MyDatabaseConnection` in [`Web.config`](Web.config).

## Project structure

```
├── Home Page.aspx            entry point: choose customer or admin
├── CustomerAction.aspx       customer portal: sign in or browse
├── Customer Web Page.aspx    signed-in customer dashboard
├── adminLogin.aspx           admin sign-in
├── adminPage.aspx            admin console
├── *.aspx / *.aspx.cs        one page per feature, each with its code-behind
├── Content/site.css          shared stylesheet for every page
├── database/telecom.sql      full database script (milestone 2)
├── docs/                     EERD and screenshots
└── Web.config                connection string and runtime settings
```

The interface uses a single stylesheet, [`Content/site.css`](Content/site.css). Every page uses the same top bar and layout, and the stylesheet sets colors, type and spacing as CSS variables. ASP.NET's generated markup (GridView tables, RadioButtonLists, label spans) is styled through the stylesheet, so the code‑behind did not change.

## Screenshots

The screenshots below were rendered from the pages' markup with the real stylesheet. The rows in the tables are sample data.

| Start | Customer portal |
|---|---|
| ![Start page](docs/screenshots/home.png) | ![Customer portal](docs/screenshots/customer-portal.png) |

| Admin console | Plan consumption |
|---|---|
| ![Admin console](docs/screenshots/admin-console.png) | ![Consumption report](docs/screenshots/consumption.png) |

![Wallets and their owners](docs/screenshots/wallets.png)

## Known limitations

This is a course project, and some parts were kept simple on purpose:

- **Admin sign‑in is a placeholder check in code**, not a table of admin users. See `adminLogin.aspx.cs`.
- **Customer passwords are stored in plain text** in `customer_account.pass`. A real system would store salted hashes.
- **There is no session.** The mobile number is entered again on each customer page instead of being carried from sign‑in.
- **There is no seed data.** The script builds the schema only.

## Tech stack

ASP.NET Web Forms · C# · .NET Framework 4.8 · SQL Server (T‑SQL) · LocalDB
