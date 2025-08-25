-- Add high-risk loan data for existing customers to support "High-Risk Loans" demo query

-- Add loan accounts for existing customers with poor credit scores
INSERT INTO accounts (account_id, customer_id, account_number, account_type, balance, credit_limit, interest_rate, opening_date, closing_date, status, branch_code) VALUES
-- High-risk loans for existing customers
(35, 8, 'LOAN008001', 'Credit', -15000.00, 20000.00, 0.1850, '2023-01-15', NULL, 'Active', 'BR001'),
(36, 12, 'LOAN012001', 'Credit', -8500.00, 12000.00, 0.1950, '2023-03-10', NULL, 'Active', 'BR002'),
(37, 15, 'LOAN015001', 'Credit', -22000.00, 25000.00, 0.2100, '2022-11-20', NULL, 'Active', 'BR003'),
(38, 6, 'LOAN006001', 'Credit', -6800.00, 10000.00, 0.1750, '2023-05-15', NULL, 'Active', 'BR001'),
(39, 9, 'LOAN009001', 'Credit', -18500.00, 22000.00, 0.1900, '2023-02-28', NULL, 'Active', 'BR002');

-- Add loan-related transactions
INSERT INTO transactions (account_id, transaction_type, amount, description, transaction_date, merchant_name, merchant_category, is_suspicious) VALUES
-- Loan disbursements
(35, 'Deposit', 15000.00, 'Personal Loan Disbursement', '2023-01-15', 'Bank Loan Dept', 'Loan', false),
(36, 'Deposit', 8500.00, 'Personal Loan Disbursement', '2023-03-10', 'Bank Loan Dept', 'Loan', false),
(37, 'Deposit', 22000.00, 'Personal Loan Disbursement', '2022-11-20', 'Bank Loan Dept', 'Loan', false),
(38, 'Deposit', 6800.00, 'Personal Loan Disbursement', '2023-05-15', 'Bank Loan Dept', 'Loan', false),
(39, 'Deposit', 18500.00, 'Personal Loan Disbursement', '2023-02-28', 'Bank Loan Dept', 'Loan', false),
-- Monthly loan payments (some missed indicating risk)
(35, 'Payment', 450.00, 'Loan Payment', '2024-11-15', 'Auto Payment', 'Loan Payment', false),
(36, 'Payment', 280.00, 'Loan Payment', '2024-11-15', 'Auto Payment', 'Loan Payment', false),
(37, 'Payment', 650.00, 'Loan Payment', '2024-10-15', 'Auto Payment', 'Loan Payment', false), -- Missed November
(38, 'Payment', 220.00, 'Loan Payment', '2024-11-15', 'Auto Payment', 'Loan Payment', false),
(39, 'Payment', 520.00, 'Loan Payment', '2024-09-15', 'Auto Payment', 'Loan Payment', false), -- Missed Oct & Nov
-- Late fees for missed payments
(37, 'Fee', 35.00, 'Late Payment Fee', '2024-11-16', 'Bank Fee', 'Fee', false),
(39, 'Fee', 35.00, 'Late Payment Fee', '2024-10-16', 'Bank Fee', 'Fee', false),
(39, 'Fee', 35.00, 'Late Payment Fee', '2024-11-16', 'Bank Fee', 'Fee', false),
-- Some risky spending patterns on existing accounts
(6, 'Payment', 800.00, 'Cash Advance', '2024-11-20', 'Payday Loan Co', 'Cash Advance', true),
(8, 'Payment', 350.00, 'Gambling', '2024-11-18', 'Casino', 'Entertainment', true),
(9, 'Withdrawal', 400.00, 'ATM Overdraft', '2024-11-25', 'ATM', 'ATM', true),
(12, 'Payment', 250.00, 'Pawn Shop', '2024-11-22', 'Quick Cash Pawn', 'Pawn', true),
(15, 'Payment', 600.00, 'Title Loan', '2024-11-19', 'Title Loan Co', 'Loan', true);

-- Update some existing customers to have lower credit scores for high-risk profile
UPDATE customers SET credit_score = 580, annual_income = 42000.00 WHERE customer_id = 8;
UPDATE customers SET credit_score = 620, annual_income = 38000.00 WHERE customer_id = 12;
UPDATE customers SET credit_score = 550, annual_income = 35000.00 WHERE customer_id = 15;
UPDATE customers SET credit_score = 640, annual_income = 41000.00 WHERE customer_id = 6;
UPDATE customers SET credit_score = 590, annual_income = 39000.00 WHERE customer_id = 9;