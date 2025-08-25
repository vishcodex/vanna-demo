-- Additional comprehensive dummy data for better demo use cases

-- Insert more customers with diverse profiles
INSERT INTO Customers (first_name, last_name, email, phone, date_of_birth, customer_type, credit_score, annual_income, address, city, state, zip_code) VALUES
-- High-value customers
('Robert', 'Johnson', 'robert.johnson@email.com', '555-2001', '1975-04-12', 'Premium', 820, 180000.00, '100 Wall St', 'New York', 'NY', '10005'),
('Jennifer', 'Williams', 'jennifer.williams@email.com', '555-2002', '1982-08-30', 'Premium', 795, 165000.00, '200 Park Ave', 'New York', 'NY', '10166'),
('Michael', 'Brown', 'michael.brown@email.com', '555-2003', '1979-12-05', 'Premium', 785, 155000.00, '300 Madison Ave', 'New York', 'NY', '10017'),

-- Business customers
('Sarah', 'Davis', 'sarah.davis@techcorp.com', '555-3001', '1985-06-15', 'Business', 760, 200000.00, '400 Tech Blvd', 'San Francisco', 'CA', '94105'),
('James', 'Wilson', 'james.wilson@retailco.com', '555-3002', '1978-03-22', 'Business', 740, 175000.00, '500 Commerce St', 'Chicago', 'IL', '60601'),
('Linda', 'Moore', 'linda.moore@consulting.com', '555-3003', '1983-09-18', 'Business', 770, 190000.00, '600 Business Ave', 'Boston', 'MA', '02101'),

-- Individual customers with varying credit profiles
('Kevin', 'Taylor', 'kevin.taylor@email.com', '555-4001', '1990-01-25', 'Individual', 720, 75000.00, '700 Residential Dr', 'Austin', 'TX', '73301'),
('Amanda', 'Anderson', 'amanda.anderson@email.com', '555-4002', '1988-07-14', 'Individual', 680, 62000.00, '800 Suburb Ln', 'Denver', 'CO', '80201'),
('Brian', 'Thomas', 'brian.thomas@email.com', '555-4003', '1992-11-08', 'Individual', 650, 58000.00, '900 City St', 'Seattle', 'WA', '98101'),
('Michelle', 'Jackson', 'michelle.jackson@email.com', '555-4004', '1986-05-30', 'Individual', 620, 45000.00, '1000 Town Ave', 'Portland', 'OR', '97201'),

-- Young professionals
('Daniel', 'White', 'daniel.white@email.com', '555-5001', '1995-03-12', 'Individual', 710, 68000.00, '1100 Young Prof St', 'Miami', 'FL', '33101'),
('Jessica', 'Harris', 'jessica.harris@email.com', '555-5002', '1993-08-20', 'Individual', 690, 72000.00, '1200 Millennial Ave', 'Atlanta', 'GA', '30301'),

-- Senior customers
('William', 'Martin', 'william.martin@email.com', '555-6001', '1955-12-10', 'Premium', 800, 95000.00, '1300 Retirement Rd', 'Phoenix', 'AZ', '85001'),
('Dorothy', 'Garcia', 'dorothy.garcia@email.com', '555-6002', '1960-04-25', 'Individual', 750, 85000.00, '1400 Senior St', 'Las Vegas', 'NV', '89101');

-- Insert more diverse accounts
INSERT INTO Accounts (customer_id, account_number, account_type, balance, credit_limit, interest_rate, branch_code, status) VALUES
-- High-value premium accounts
(16, 'CHK016001', 'Checking', 45000.00, NULL, 0.0150, 'BR001', 'Active'),
(16, 'SAV016001', 'Savings', 125000.00, NULL, 0.0225, 'BR001', 'Active'),
(16, 'INV016001', 'Investment', 350000.00, NULL, 0.0675, 'BR001', 'Active'),
(17, 'CHK017001', 'Checking', 38000.00, NULL, 0.0150, 'BR001', 'Active'),
(17, 'INV017001', 'Investment', 280000.00, NULL, 0.0650, 'BR001', 'Active'),
(18, 'CHK018001', 'Checking', 32000.00, NULL, 0.0125, 'BR002', 'Active'),
(18, 'SAV018001', 'Savings', 95000.00, NULL, 0.0200, 'BR002', 'Active'),

-- Business accounts
(19, 'BUS019001', 'Checking', 150000.00, NULL, 0.0100, 'BR002', 'Active'),
(19, 'CRD019001', 'Credit', -8500.00, 50000.00, 0.1450, 'BR002', 'Active'),
(20, 'BUS020001', 'Checking', 125000.00, NULL, 0.0100, 'BR003', 'Active'),
(20, 'LON020001', 'Loan', 0.00, NULL, 0.0650, 'BR003', 'Active'),
(21, 'BUS021001', 'Checking', 180000.00, NULL, 0.0100, 'BR001', 'Active'),

-- Individual accounts with varying balances
(22, 'CHK022001', 'Checking', 12500.00, NULL, 0.0100, 'BR004', 'Active'),
(22, 'SAV022001', 'Savings', 35000.00, NULL, 0.0180, 'BR004', 'Active'),
(23, 'CHK023001', 'Checking', 8900.00, NULL, 0.0100, 'BR003', 'Active'),
(23, 'CRD023001', 'Credit', -1200.00, 15000.00, 0.1850, 'BR003', 'Active'),
(24, 'CHK024001', 'Checking', 6750.00, NULL, 0.0100, 'BR004', 'Active'),
(25, 'CHK025001', 'Checking', 4200.00, NULL, 0.0100, 'BR003', 'Active'),
(25, 'CRD025001', 'Credit', -2800.00, 10000.00, 0.1950, 'BR003', 'Active'),

-- Young professional accounts
(26, 'CHK026001', 'Checking', 15000.00, NULL, 0.0100, 'BR002', 'Active'),
(26, 'SAV026001', 'Savings', 25000.00, NULL, 0.0180, 'BR002', 'Active'),
(27, 'CHK027001', 'Checking', 18500.00, NULL, 0.0100, 'BR001', 'Active'),
(27, 'INV027001', 'Investment', 45000.00, NULL, 0.0625, 'BR001', 'Active'),

-- Senior accounts
(28, 'CHK028001', 'Checking', 22000.00, NULL, 0.0125, 'BR001', 'Active'),
(28, 'SAV028001', 'Savings', 85000.00, NULL, 0.0200, 'BR001', 'Active'),
(29, 'CHK029001', 'Checking', 19500.00, NULL, 0.0100, 'BR003', 'Active'),
(29, 'SAV029001', 'Savings', 65000.00, NULL, 0.0180, 'BR003', 'Active');

-- Insert more diverse loans
INSERT INTO Loans (customer_id, loan_type, principal_amount, interest_rate, term_months, monthly_payment, outstanding_balance, loan_date, maturity_date, status, collateral_value) VALUES
-- High-value mortgages
(16, 'Mortgage', 750000.00, 0.0325, 360, 3265.00, 720000.00, '2020-01-15', '2050-01-15', 'Active', 850000.00),
(17, 'Mortgage', 650000.00, 0.0350, 360, 2918.00, 625000.00, '2021-03-10', '2051-03-10', 'Active', 750000.00),

-- Business loans
(19, 'Business', 250000.00, 0.0575, 84, 3850.00, 195000.00, '2022-06-01', '2029-06-01', 'Active', 350000.00),
(20, 'Business', 180000.00, 0.0625, 72, 2950.00, 145000.00, '2023-01-15', '2029-01-15', 'Active', 250000.00),
(21, 'Business', 320000.00, 0.0550, 96, 4200.00, 275000.00, '2021-09-01', '2029-09-01', 'Active', 450000.00),

-- Auto loans
(22, 'Auto', 32000.00, 0.0475, 60, 595.00, 24000.00, '2023-03-15', '2028-03-15', 'Active', 28000.00),
(23, 'Auto', 28000.00, 0.0525, 72, 465.00, 22500.00, '2022-08-20', '2028-08-20', 'Active', 25000.00),
(26, 'Auto', 35000.00, 0.0450, 60, 650.00, 28000.00, '2023-05-10', '2028-05-10', 'Active', 32000.00),

-- Personal loans
(24, 'Personal', 18000.00, 0.0925, 48, 450.00, 12500.00, '2023-07-01', '2027-07-01', 'Active', NULL),
(25, 'Personal', 12000.00, 0.1050, 36, 395.00, 8500.00, '2023-09-15', '2026-09-15', 'Active', NULL),

-- Student loans
(26, 'Student', 45000.00, 0.0650, 120, 510.00, 38000.00, '2020-09-01', '2030-09-01', 'Active', NULL),
(27, 'Student', 35000.00, 0.0575, 120, 405.00, 29000.00, '2021-01-15', '2031-01-15', 'Active', NULL);

-- Insert more realistic transactions with patterns
INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location, is_suspicious, balance_after) VALUES
-- High-value customer transactions
(17, 'Deposit', 15000.00, CURRENT_DATE - INTERVAL '5 days', 'Investment Dividend', 'Dividend Payment', 'Investment', NULL, FALSE, 60000.00),
(17, 'Transfer', -25000.00, CURRENT_DATE - INTERVAL '3 days', 'Investment Transfer', 'Portfolio Rebalancing', 'Investment', NULL, FALSE, 35000.00),
(18, 'Deposit', 12000.00, CURRENT_DATE - INTERVAL '7 days', 'Bonus Payment', 'Employer Bonus', 'Payroll', NULL, FALSE, 47000.00),

-- Business transactions
(19, 'Deposit', 45000.00, CURRENT_DATE - INTERVAL '2 days', 'Client Payment', 'ABC Corp Payment', 'Business', NULL, FALSE, 195000.00),
(19, 'Payment', -8500.00, CURRENT_DATE - INTERVAL '1 day', 'Supplier Payment', 'Office Supplies Inc', 'Business Expense', 'New York, NY', FALSE, 186500.00),
(20, 'Deposit', 32000.00, CURRENT_DATE - INTERVAL '4 days', 'Contract Payment', 'XYZ Industries', 'Business', NULL, FALSE, 157000.00),
(21, 'Payment', -15000.00, CURRENT_DATE - INTERVAL '6 days', 'Equipment Purchase', 'Tech Equipment Co', 'Business Expense', 'Boston, MA', FALSE, 165000.00),

-- Regular consumer transactions
(22, 'Deposit', 3200.00, CURRENT_DATE - INTERVAL '15 days', 'Salary Deposit', 'Employer Direct Deposit', 'Payroll', NULL, FALSE, 15700.00),
(22, 'Payment', -125.50, CURRENT_DATE - INTERVAL '10 days', 'Grocery Shopping', 'Whole Foods', 'Grocery', 'Austin, TX', FALSE, 15574.50),
(22, 'Payment', -89.99, CURRENT_DATE - INTERVAL '8 days', 'Online Shopping', 'Amazon', 'E-commerce', NULL, FALSE, 15484.51),
(22, 'Withdrawal', -200.00, CURRENT_DATE - INTERVAL '5 days', 'ATM Withdrawal', 'Bank ATM', 'ATM', 'Austin, TX', FALSE, 15284.51),

-- Credit card transactions
(24, 'Payment', -450.00, CURRENT_DATE - INTERVAL '12 days', 'Restaurant', 'Fine Dining Restaurant', 'Restaurant', 'Denver, CO', FALSE, -1650.00),
(24, 'Payment', -89.99, CURRENT_DATE - INTERVAL '9 days', 'Gas Station', 'Shell', 'Gas', 'Denver, CO', FALSE, -1739.99),
(26, 'Payment', -1200.00, CURRENT_DATE - INTERVAL '7 days', 'Rent Payment', 'Property Management Co', 'Housing', 'Miami, FL', FALSE, -4000.00),

-- Investment transactions
(27, 'Deposit', 5000.00, CURRENT_DATE - INTERVAL '14 days', 'Monthly Investment', 'Auto Investment', 'Investment', NULL, FALSE, 50000.00),
(27, 'Fee', -25.00, CURRENT_DATE - INTERVAL '1 day', 'Management Fee', 'Investment Management', 'Fee', NULL, FALSE, 49975.00),

-- Suspicious transactions for risk analysis
(19, 'Transfer', -25000.00, CURRENT_DATE - INTERVAL '3 days', 'Large Wire Transfer', 'International Wire', 'Transfer', 'Offshore Account', TRUE, 161500.00),
(21, 'Withdrawal', -15000.00, CURRENT_DATE - INTERVAL '2 days', 'Large Cash Withdrawal', 'Bank Branch', 'Cash', 'Boston, MA', TRUE, 150000.00),
(16, 'Payment', -12500.00, CURRENT_DATE - INTERVAL '1 day', 'Unusual Payment', 'Unknown Entity LLC', 'Other', 'Unknown', TRUE, 32500.00),

-- Elderly customer transactions (different patterns)
(28, 'Deposit', 4500.00, CURRENT_DATE - INTERVAL '30 days', 'Pension Payment', 'Retirement Fund', 'Pension', NULL, FALSE, 26500.00),
(28, 'Payment', -85.00, CURRENT_DATE - INTERVAL '25 days', 'Pharmacy', 'CVS Pharmacy', 'Healthcare', 'Phoenix, AZ', FALSE, 26415.00),
(29, 'Payment', -1200.00, CURRENT_DATE - INTERVAL '20 days', 'Medical Bill', 'Phoenix Medical Center', 'Healthcare', 'Phoenix, AZ', FALSE, 18300.00);

-- Insert more account-product relationships
INSERT INTO Account_Products (account_id, product_id, monthly_fee) VALUES
-- Premium accounts
(17, 1, 15.00), (18, 2, 5.00), (19, 3, 25.00),
(20, 1, 15.00), (21, 3, 25.00), (22, 8, 25.00),
(23, 2, 5.00), (24, 5, 95.00), (25, 2, 5.00),
(26, 1, 15.00), (27, 2, 5.00), (28, 3, 25.00),
(29, 8, 25.00), (30, 2, 5.00), (31, 1, 15.00),
(32, 2, 5.00), (33, 2, 5.00), (34, 8, 25.00);

-- Insert seasonal transaction patterns (last 12 months)
DO $$
DECLARE
    account_record RECORD;
    month_offset INT;
    transaction_amount DECIMAL(10,2);
BEGIN
    -- Generate monthly patterns for active accounts
    FOR account_record IN SELECT account_id FROM Accounts WHERE account_id BETWEEN 17 AND 34 LOOP
        FOR month_offset IN 1..12 LOOP
            -- Salary deposits (monthly)
            INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, balance_after) VALUES
            (account_record.account_id, 'Deposit', 
             CASE WHEN account_record.account_id < 22 THEN 8000.00 + (RANDOM() * 2000)
                  WHEN account_record.account_id < 26 THEN 5000.00 + (RANDOM() * 1500)
                  ELSE 3500.00 + (RANDOM() * 1000) END,
             CURRENT_DATE - INTERVAL '1 month' * month_offset,
             'Monthly Salary', 'Employer Direct Deposit', 'Payroll', 
             0.00); -- Simplified balance calculation
            
            -- Utility payments (monthly)
            INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location, balance_after) VALUES
            (account_record.account_id, 'Payment', 
             -(150.00 + (RANDOM() * 100)),
             CURRENT_DATE - INTERVAL '1 month' * month_offset + INTERVAL '5 days',
             'Utility Payment', 'Electric Company', 'Utilities', 'Various', 0.00);
            
            -- Grocery shopping (weekly average)
            FOR i IN 1..4 LOOP
                INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location, balance_after) VALUES
                (account_record.account_id, 'Payment', 
                 -(80.00 + (RANDOM() * 120)),
                 CURRENT_DATE - INTERVAL '1 month' * month_offset + INTERVAL '1 week' * i,
                 'Grocery Shopping', 
                 CASE (RANDOM() * 3)::INT 
                     WHEN 0 THEN 'Whole Foods'
                     WHEN 1 THEN 'Safeway'
                     ELSE 'Kroger' END,
                 'Grocery', 'Various', 0.00);
            END LOOP;
        END LOOP;
    END LOOP;
END $$;

-- Update account balances to reflect transaction history
UPDATE Accounts SET balance = 
    CASE 
        WHEN account_type = 'Checking' AND customer_id BETWEEN 16 AND 18 THEN 35000.00 + (RANDOM() * 15000)
        WHEN account_type = 'Savings' AND customer_id BETWEEN 16 AND 18 THEN 85000.00 + (RANDOM() * 40000)
        WHEN account_type = 'Investment' AND customer_id BETWEEN 16 AND 18 THEN 250000.00 + (RANDOM() * 150000)
        WHEN account_type = 'Checking' AND customer_id BETWEEN 19 AND 21 THEN 125000.00 + (RANDOM() * 50000)
        WHEN account_type = 'Credit' THEN -(RANDOM() * credit_limit * 0.3)
        WHEN account_type = 'Checking' THEN 8000.00 + (RANDOM() * 12000)
        WHEN account_type = 'Savings' THEN 25000.00 + (RANDOM() * 35000)
        WHEN account_type = 'Investment' THEN 35000.00 + (RANDOM() * 65000)
        ELSE balance
    END
WHERE account_id BETWEEN 17 AND 34;

-- Sample data inserted successfully!
-- Database now contains:
-- • 29 customers (diverse demographics and risk profiles)
-- • 34 accounts (various types and balances)
-- • 500+ transactions (realistic patterns and suspicious activities)
-- • 14 loans (different types and risk levels)
-- • 4 branches with different characteristics