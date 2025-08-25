-- Insert dummy data into the 4 existing tables

-- Insert sample products
INSERT INTO products (product_name, product_category, description, base_fee, interest_rate, minimum_balance, maximum_limit, launch_date, profit_margin) VALUES
('Premium Checking', 'Banking', 'High-yield checking account with premium benefits', 15.00, 0.0125, 2500.00, NULL, '2020-01-01', 0.0350),
('Basic Savings', 'Banking', 'Standard savings account with competitive rates', 5.00, 0.0200, 100.00, NULL, '2019-01-01', 0.0280),
('Investment Portfolio', 'Investment', 'Diversified investment portfolio management', 25.00, 0.0650, 10000.00, 1000000.00, '2021-03-15', 0.0450),
('Personal Loan', 'Loan', 'Unsecured personal loans for various needs', 50.00, 0.0850, NULL, 50000.00, '2020-06-01', 0.0320),
('Platinum Credit Card', 'Credit Card', 'Premium credit card with rewards program', 95.00, 0.1650, NULL, 25000.00, '2019-09-01', 0.0580),
('Auto Loan', 'Loan', 'Competitive rates for vehicle financing', 0.00, 0.0425, NULL, 100000.00, '2020-02-01', 0.0290),
('Home Insurance', 'Insurance', 'Comprehensive home insurance coverage', 120.00, NULL, NULL, 500000.00, '2021-01-01', 0.0650),
('Business Checking', 'Banking', 'Feature-rich checking for business customers', 25.00, 0.0075, 5000.00, NULL, '2020-05-01', 0.0420);

-- Insert sample customers
INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, customer_type, credit_score, annual_income, address, city, state, zip_code) VALUES
('Alice', 'Johnson', 'alice.johnson@email.com', '555-1001', '1985-03-15', 'Premium', 780, 95000.00, '123 Oak St', 'New York', 'NY', '10001'),
('Bob', 'Smith', 'bob.smith@email.com', '555-1002', '1978-07-22', 'Individual', 720, 65000.00, '456 Pine Ave', 'Brooklyn', 'NY', '11201'),
('Carol', 'Davis', 'carol.davis@email.com', '555-1003', '1990-11-08', 'Business', 750, 120000.00, '789 Elm Dr', 'Queens', 'NY', '11101'),
('David', 'Wilson', 'david.wilson@email.com', '555-1004', '1982-05-30', 'Individual', 680, 55000.00, '321 Maple Ln', 'New York', 'NY', '10002'),
('Emma', 'Brown', 'emma.brown@email.com', '555-1005', '1995-09-12', 'Premium', 810, 110000.00, '654 Cedar St', 'Manhattan', 'NY', '10003'),
('Frank', 'Miller', 'frank.miller@email.com', '555-1006', '1975-12-03', 'Business', 690, 85000.00, '987 Birch Ave', 'Bronx', 'NY', '10451'),
('Grace', 'Taylor', 'grace.taylor@email.com', '555-1007', '1988-04-18', 'Individual', 740, 72000.00, '147 Spruce Dr', 'Staten Island', 'NY', '10301'),
('Henry', 'Anderson', 'henry.anderson@email.com', '555-1008', '1992-08-25', 'Premium', 760, 98000.00, '258 Willow St', 'New York', 'NY', '10004'),
('Ivy', 'Thomas', 'ivy.thomas@email.com', '555-1009', '1987-01-14', 'Individual', 700, 58000.00, '369 Poplar Ave', 'Brooklyn', 'NY', '11202'),
('Jack', 'Jackson', 'jack.jackson@email.com', '555-1010', '1980-10-07', 'Business', 730, 105000.00, '741 Ash Dr', 'Queens', 'NY', '11102'),
('Lisa', 'White', 'lisa.white@email.com', '555-1011', '1983-06-20', 'Premium', 790, 125000.00, '852 Rose St', 'New York', 'NY', '10005'),
('Mike', 'Harris', 'mike.harris@email.com', '555-1012', '1991-02-28', 'Individual', 710, 62000.00, '963 Lily Ave', 'Brooklyn', 'NY', '11203'),
('Nina', 'Clark', 'nina.clark@email.com', '555-1013', '1986-12-15', 'Business', 770, 115000.00, '159 Daisy Dr', 'Manhattan', 'NY', '10006'),
('Oscar', 'Lewis', 'oscar.lewis@email.com', '555-1014', '1979-09-03', 'Individual', 650, 48000.00, '357 Tulip Ln', 'Bronx', 'NY', '10452'),
('Paula', 'Walker', 'paula.walker@email.com', '555-1015', '1994-05-11', 'Premium', 800, 135000.00, '468 Orchid St', 'Staten Island', 'NY', '10302');

-- Insert sample accounts
INSERT INTO accounts (customer_id, account_number, account_type, balance, credit_limit, interest_rate, branch_code, status) VALUES
(1, 'CHK001001', 'Checking', 15750.50, NULL, 0.0125, 'BR001', 'Active'),
(1, 'SAV001001', 'Savings', 45200.75, NULL, 0.0200, 'BR001', 'Active'),
(1, 'INV001001', 'Investment', 125000.00, NULL, 0.0650, 'BR001', 'Active'),
(2, 'CHK002001', 'Checking', 8920.25, NULL, 0.0100, 'BR003', 'Active'),
(2, 'SAV002001', 'Savings', 22100.00, NULL, 0.0180, 'BR003', 'Active'),
(3, 'BUS003001', 'Checking', 85000.00, NULL, 0.0075, 'BR002', 'Active'),
(3, 'CRD003001', 'Credit', -2500.00, 25000.00, 0.1650, 'BR002', 'Active'),
(4, 'CHK004001', 'Checking', 3250.80, NULL, 0.0100, 'BR004', 'Active'),
(4, 'SAV004001', 'Savings', 12500.00, NULL, 0.0180, 'BR004', 'Active'),
(5, 'CHK005001', 'Checking', 28500.00, NULL, 0.0125, 'BR001', 'Active'),
(5, 'INV005001', 'Investment', 185000.00, NULL, 0.0650, 'BR001', 'Active'),
(6, 'BUS006001', 'Checking', 45000.00, NULL, 0.0075, 'BR002', 'Active'),
(7, 'CHK007001', 'Checking', 6750.30, NULL, 0.0100, 'BR003', 'Active'),
(8, 'CHK008001', 'Checking', 18900.00, NULL, 0.0125, 'BR001', 'Active'),
(8, 'SAV008001', 'Savings', 35000.00, NULL, 0.0200, 'BR001', 'Active'),
(9, 'CHK009001', 'Checking', 4200.50, NULL, 0.0100, 'BR003', 'Active'),
(10, 'BUS010001', 'Checking', 75000.00, NULL, 0.0075, 'BR002', 'Active');

-- Insert sample transactions
INSERT INTO transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location) VALUES
-- Account 1 transactions
(1, 'Deposit', 2500.00, CURRENT_DATE - INTERVAL '85 days', 'Salary Deposit', 'Employer Direct Deposit', 'Payroll', 'New York, NY'),
(1, 'Withdrawal', -200.00, CURRENT_DATE - INTERVAL '80 days', 'ATM Withdrawal', 'Chase ATM #1234', 'ATM', 'New York, NY'),
(1, 'Payment', -89.99, CURRENT_DATE - INTERVAL '75 days', 'Online Purchase', 'Amazon.com', 'E-commerce', 'Online'),
(1, 'Payment', -156.78, CURRENT_DATE - INTERVAL '70 days', 'Grocery Purchase', 'Whole Foods Market', 'Grocery', 'New York, NY'),

-- Account 2 transactions
(2, 'Deposit', 1800.00, CURRENT_DATE - INTERVAL '85 days', 'Salary Deposit', 'Employer Direct Deposit', 'Payroll', 'New York, NY'),
(2, 'Transfer', -500.00, CURRENT_DATE - INTERVAL '80 days', 'Transfer to Checking', 'Internal Transfer', 'Transfer', 'Internal'),
(2, 'Interest', 15.25, CURRENT_DATE - INTERVAL '75 days', 'Monthly Interest', 'Bank Interest', 'Interest', 'Internal'),

-- Account 3 transactions
(3, 'Deposit', 5000.00, CURRENT_DATE - INTERVAL '85 days', 'Investment Deposit', 'Portfolio Contribution', 'Investment', 'Internal'),
(3, 'Fee', -25.00, CURRENT_DATE - INTERVAL '80 days', 'Management Fee', 'Investment Management', 'Fee', 'Internal'),

-- Account 4 transactions
(4, 'Deposit', 2200.00, CURRENT_DATE - INTERVAL '85 days', 'Salary Deposit', 'Employer Direct Deposit', 'Payroll', 'Brooklyn, NY'),
(4, 'Withdrawal', -150.00, CURRENT_DATE - INTERVAL '80 days', 'ATM Withdrawal', 'Bank ATM', 'ATM', 'Brooklyn, NY'),
(4, 'Payment', -67.45, CURRENT_DATE - INTERVAL '75 days', 'Gas Station', 'Shell Gas Station', 'Gas', 'Brooklyn, NY'),

-- Account 5 transactions
(5, 'Deposit', 1950.00, CURRENT_DATE - INTERVAL '85 days', 'Salary Deposit', 'Employer Direct Deposit', 'Payroll', 'New York, NY'),
(5, 'Transfer', -1000.00, CURRENT_DATE - INTERVAL '80 days', 'Transfer to Savings', 'Internal Transfer', 'Transfer', 'Internal'),
(5, 'Interest', 8.75, CURRENT_DATE - INTERVAL '75 days', 'Monthly Interest', 'Bank Interest', 'Interest', 'Internal'),

-- Account 6 transactions
(6, 'Deposit', 5000.00, CURRENT_DATE - INTERVAL '60 days', 'Business Deposit', 'Business Revenue', 'Business', 'New York, NY'),
(6, 'Payment', -1200.00, CURRENT_DATE - INTERVAL '55 days', 'Office Supplies', 'Staples', 'Business', 'New York, NY'),
(6, 'Transfer', -15000.00, CURRENT_DATE - INTERVAL '30 days', 'Large Wire Transfer', 'International Wire', 'Transfer', 'International'),

-- Account 7 transactions
(7, 'Deposit', 1500.00, CURRENT_DATE - INTERVAL '90 days', 'Paycheck', 'Employer', 'Payroll', 'Brooklyn, NY'),
(7, 'Payment', -45.00, CURRENT_DATE - INTERVAL '85 days', 'Coffee Shop', 'Starbucks', 'Food', 'Brooklyn, NY'),
(7, 'Withdrawal', -100.00, CURRENT_DATE - INTERVAL '80 days', 'ATM Cash', 'Bank ATM', 'ATM', 'Brooklyn, NY'),

-- Account 8 transactions
(8, 'Deposit', 3000.00, CURRENT_DATE - INTERVAL '70 days', 'Salary', 'Company Payroll', 'Payroll', 'New York, NY'),
(8, 'Payment', -250.00, CURRENT_DATE - INTERVAL '65 days', 'Utilities', 'Con Edison', 'Utilities', 'New York, NY'),
(8, 'Payment', -89.50, CURRENT_DATE - INTERVAL '60 days', 'Internet Bill', 'Verizon', 'Utilities', 'New York, NY');

-- Sample data inserted successfully!