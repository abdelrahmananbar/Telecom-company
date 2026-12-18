-- Sample data for trying the app. Run it once, after telecom.sql, on an empty database.
-- Every person, number and shop here is made up.
-- Dates are relative to today, so "this month" and "last 5 months" always have rows.
--
-- Sign in as a customer with 01012345678 / demo123 (any account below uses demo123).

USE Milestone2DB_24;
GO

SET NOCOUNT ON;

DECLARE @today date = CAST(GETDATE() AS date);

-- People and lines ---------------------------------------------------------

INSERT INTO customer_profile (nationalID, first_name, last_name, email, address, date_of_birth) VALUES
(1001, 'Mona',  'Hassan',  'mona.hassan@example.com',  '12 Nile St, Cairo',         '1996-03-14'),
(1002, 'Karim', 'Adel',    'karim.adel@example.com',   '4 Tahrir Sq, Cairo',        '1992-11-02'),
(1003, 'Salma', 'Fathy',   'salma.fathy@example.com',  '27 Corniche Rd, Alexandria','1999-07-21'),
(1004, 'Omar',  'Nabil',   'omar.nabil@example.com',   '9 Pyramids Rd, Giza',       '1988-01-30'),
(1005, 'Laila', 'Mostafa', 'laila.mostafa@example.com','33 Canal St, Ismailia',     '2001-05-09');

INSERT INTO customer_account (mobileNo, pass, balance, account_type, start_date, status, points, nationalID) VALUES
('01012345678', 'demo123', 150.0, 'prepaid',       DATEADD(year, -3, @today),  'active', 0, 1001),
('01123456789', 'demo123',  40.5, 'postpaid',      DATEADD(year, -2, @today),  'active', 0, 1002),
('01234567890', 'demo123',   0.0, 'pay-as-you-go', DATEADD(month, -8, @today), 'active', 0, 1003),
('01098765432', 'demo123', 320.0, 'postpaid',      DATEADD(year, -4, @today),  'active', 0, 1004),
('01555123456', 'demo123',  12.0, 'prepaid',       DATEADD(month, -3, @today), 'onhold', 0, 1005);

INSERT INTO Wallet (current_balance, currency, last_modified_date, nationalID, mobileNo) VALUES
(1250.00, 'egp', DATEADD(day, -16, @today), 1001, '01012345678'),
( 310.50, 'egp', DATEADD(day,  -4, @today), 1002, '01123456789'),
(  78.25, 'egp', DATEADD(day, -30, @today), 1003, '01234567890'),
(4020.00, 'egp', DATEADD(day,  -1, @today), 1004, '01098765432');
-- Laila (1005) has no wallet, so "Wallet link check" has a negative case.

INSERT INTO transfer_money (walletID1, walletID2, amount, transfer_date) VALUES
(1, 2, 200.00, DATEADD(day, -40, @today)),
(1, 3,  50.00, DATEADD(day, -12, @today)),
(4, 1, 500.00, DATEADD(day, -20, @today)),
(2, 3,  75.00, DATEADD(day,  -6, @today));

-- Plans, subscriptions and usage ------------------------------------------

INSERT INTO Service_plan (name, price, SMS_offered, minutes_offered, data_offered, description) VALUES
('Basic',   100,  100,  300,  5, 'Everyday calls and light data'),
('Plus',    180,  300,  800, 15, 'More data for streaming'),
('Premium', 320, 1000, 2000, 40, 'Heavy data and roaming'),
('Family',  450, 1500, 3000, 60, 'Shared allowance for four lines');

INSERT INTO Subscription (mobileNo, planID, subscription_date, status) VALUES
('01012345678', 3, DATEADD(month, -2, @today), 'active'),
('01012345678', 1, DATEADD(month, -9, @today), 'onhold'),
('01123456789', 2, DATEADD(month, -1, @today), 'active'),
('01234567890', 1, DATEADD(month, -4, @today), 'active'),
('01098765432', 4, DATEADD(month, -7, @today), 'active'),
('01098765432', 3, DATEADD(day,  -10, @today), 'onhold'),
('01555123456', 2, DATEADD(month, -3, @today), 'onhold');

INSERT INTO Plan_Usage (start_date, end_date, data_consumption, minutes_used, SMS_sent, mobileNo, planID) VALUES
(DATEADD(day, -60, @today), DATEADD(day, -31, @today), 2450, 312, 45, '01012345678', 3),
(DATEADD(day, -30, @today), DATEADD(day,  -1, @today), 1980, 276, 30, '01012345678', 3),
(DATEFROMPARTS(YEAR(@today), MONTH(@today), 1), @today, 640, 95, 12, '01012345678', 3),
(DATEADD(day, -28, @today), @today, 3105, 401, 62, '01123456789', 2),
(DATEADD(day, -90, @today), DATEADD(day, -61, @today), 820, 150, 20, '01234567890', 1),
(DATEFROMPARTS(YEAR(@today), MONTH(@today), 1), @today, 4200, 880, 140, '01098765432', 4);

-- Payments ------------------------------------------------------------------

INSERT INTO Payment (amount, date_of_payment, payment_method, status, mobileNo) VALUES
(320.0, DATEADD(month, -2, @today),  'credit', 'successful', '01012345678'),  -- 1: plain balance payment
(450.0, DATEADD(day,  -20, @today),  'credit', 'successful', '01012345678'),  -- 2: Premium, paid extra
(180.0, DATEADD(month, -1, @today),  'cash',   'successful', '01123456789'),  -- 3: Plus
(100.0, DATEADD(year,  -1, @today),  'cash',   'successful', '01234567890'),  -- 4: Basic, last year
(250.0, DATEADD(day,  -10, @today),  'credit', 'successful', '01098765432'),  -- 5: Premium, short of price
(450.0, DATEADD(year,  -1, @today),  'credit', 'successful', '01098765432'),  -- 6: Family, last year
( 60.0, DATEADD(day,   -5, @today),  'cash',   'rejected',   '01555123456'),  -- 7: rejected
(100.0, DATEADD(year,  -1, @today),  'credit', 'successful', '01012345678');  -- 8: Basic, last year

INSERT INTO process_payment (paymentID, planID) VALUES
(2, 3), (3, 2), (4, 1), (5, 3), (6, 4), (8, 1);

-- Benefits --------------------------------------------------------------------

INSERT INTO Benefits (description, validity_date, status, mobileNo) VALUES
('Loyalty points on Premium',     DATEADD(month,  6, @today), 'active',  '01012345678'),  -- 1
('10% cashback on renewals',      DATEADD(month,  3, @today), 'active',  '01012345678'),  -- 2
('500 bonus SMS',                 DATEADD(month,  1, @today), 'active',  '01012345678'),  -- 3
('Weekend data boost',            DATEADD(month,  2, @today), 'active',  '01123456789'),  -- 4
('Family plan points',            DATEADD(month,  4, @today), 'active',  '01098765432'),  -- 5
('Cashback on family top-ups',    DATEADD(month,  5, @today), 'active',  '01098765432'),  -- 6
('Summer offer',                  DATEADD(month, -1, @today), 'expired', '01234567890');  -- 7

INSERT INTO plan_provides_benefits (benefitid, planID) VALUES
(1, 3), (2, 3), (3, 3), (4, 2), (5, 4), (6, 4), (7, 1);

INSERT INTO Points_group (benefitID, pointsAmount, paymentId) VALUES
(1, 120, 1), (1, 80, 2), (1, 40, 8), (5, 200, 6), (4, 60, 3);

INSERT INTO Exclusive_offer (benefitID, internet_offered, SMS_offered, minutes_offered) VALUES
(3, 0, 500, 0),
(4, 5, 0, 0),
(5, 2, 200, 100);

INSERT INTO Cashback (benefitID, walletID, amount, credit_date) VALUES
(2, 1, 32, DATEADD(month, -2, @today)),
(2, 1, 45, DATEADD(day,  -20, @today)),
(6, 4, 45, DATEADD(year,  -1, @today));

-- Shops and vouchers ----------------------------------------------------------

INSERT INTO shop (name, Category) VALUES
('Delta Electronics', 'Electronics'),  -- 1
('Corner Books',      'Books'),        -- 2
('ShopNile',          'Marketplace'),  -- 3
('GadgetHub Online',  'Electronics');  -- 4

INSERT INTO Physical_shop (shopID, address, working_hours) VALUES
(1, '18 Talaat Harb St, Cairo', '10:00-22:00'),
(2, '5 Fouad St, Alexandria',   '09:00-21:00');

INSERT INTO E_shop (shopID, URL, rating) VALUES
(3, 'https://shopnile.example',  4),
(4, 'https://gadgethub.example', 5);

INSERT INTO Voucher (value, expiry_date, points, mobileNo, redeem_date, shopid) VALUES
(150, DATEADD(month, 3, @today), 100, '01012345678', DATEADD(day, -15, @today), 1),  -- redeemed in store
(300, DATEADD(month, 5, @today), 200, '01012345678', DATEADD(day,  -3, @today), 3),  -- redeemed online
( 80, DATEADD(month, 2, @today),  60, '01098765432', DATEADD(day, -25, @today), 4),
(200, DATEADD(month, 6, @today), 150, NULL, NULL, 2),                                 -- free to redeem
( 50, DATEADD(month, 4, @today),  40, NULL, NULL, 3);                                 -- free to redeem

-- Support tickets -------------------------------------------------------------

INSERT INTO Technical_support_ticket (mobileNo, issue_description, priority_level, status) VALUES
('01012345678', 'No 4G signal at home',        2, 'Open'),
('01012345678', 'Bill shows a double charge',  1, 'In progress'),
('01012345678', 'Voicemail not working',       3, 'Resolved'),
('01123456789', 'Cannot send SMS abroad',      2, 'Resolved'),
('01098765432', 'Family line not activated',   1, 'Open');

-- Points totals match the points groups above. (Total_Points_Account would compute the
-- same totals but also clears the groups, which the "Payments and points" report reads.)
UPDATE customer_account SET points = 240 WHERE mobileNo = '01012345678';
UPDATE customer_account SET points = 60  WHERE mobileNo = '01123456789';
UPDATE customer_account SET points = 200 WHERE mobileNo = '01098765432';
GO
