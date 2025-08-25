-- Enhanced dummy data to make demo queries more meaningful
-- Add more diverse transactions with larger amounts to existing accounts

INSERT INTO transactions (account_id, transaction_type, amount, description, transaction_date, merchant_name, merchant_category, is_suspicious) VALUES
-- Large recent transactions for "Large Transactions" query
(1, 'Deposit', 50000.00, 'Investment Dividend Payment', '2024-12-01', 'Investment Corp', 'Investment', false),
(2, 'Withdrawal', 25000.00, 'Real Estate Purchase Down Payment', '2024-11-28', 'Real Estate Agency', 'Real Estate', false),
(3, 'Transfer', 75000.00, 'Business Investment Transfer', '2024-11-25', 'Business Bank', 'Business', false),
(4, 'Deposit', 100000.00, 'Stock Sale Proceeds', '2024-11-20', 'Stock Broker', 'Investment', false),
(5, 'Withdrawal', 35000.00, 'Luxury Car Purchase', '2024-11-15', 'Luxury Auto Dealer', 'Automotive', false),
(6, 'Payment', 15000.00, 'Home Renovation', '2024-11-10', 'Construction Co', 'Home Improvement', false),
(7, 'Deposit', 80000.00, 'Bonus Payment', '2024-11-05', 'Employer Corp', 'Salary', false),
(8, 'Transfer', 45000.00, 'Investment Portfolio Rebalancing', '2024-10-30', 'Investment Firm', 'Investment', false),
(9, 'Withdrawal', 20000.00, 'Vacation Expenses', '2024-10-25', 'Travel Agency', 'Travel', false),
(10, 'Deposit', 60000.00, 'Consulting Fee', '2024-10-20', 'Consulting Client', 'Business', false),

-- Suspicious transactions for fraud detection queries
(11, 'Withdrawal', 9500.00, 'ATM Withdrawal', '2024-12-02 02:30:00', 'ATM Location Unknown', 'ATM', true),
(12, 'Transfer', 8750.00, 'Online Transfer', '2024-12-01 23:45:00', 'Unknown Recipient', 'Online', true),
(13, 'Payment', 7200.00, 'Card Payment', '2024-11-30 03:15:00', 'Suspicious Merchant', 'Retail', true),
(14, 'Withdrawal', 6800.00, 'Cash Advance', '2024-11-29 01:20:00', 'Foreign ATM', 'ATM', true),
(15, 'Transfer', 12000.00, 'Wire Transfer', '2024-11-28 22:10:00', 'Offshore Account', 'Wire', true),

-- Regular transactions with varying amounts
(16, 'Deposit', 3500.00, 'Salary Deposit', '2024-12-01', 'ABC Company', 'Salary', false),
(17, 'Payment', 1200.00, 'Mortgage Payment', '2024-12-01', 'Bank Mortgage', 'Housing', false),
(1, 'Payment', 850.00, 'Utilities', '2024-11-30', 'Electric Company', 'Utilities', false),
(2, 'Withdrawal', 500.00, 'Grocery Shopping', '2024-11-30', 'Supermarket', 'Groceries', false),
(3, 'Payment', 2200.00, 'Insurance Premium', '2024-11-29', 'Insurance Co', 'Insurance', false),
(4, 'Deposit', 4500.00, 'Freelance Payment', '2024-11-29', 'Client Corp', 'Business', false),
(5, 'Payment', 750.00, 'Phone Bill', '2024-11-28', 'Telecom Provider', 'Utilities', false),
(6, 'Withdrawal', 300.00, 'Restaurant', '2024-11-28', 'Fine Dining', 'Dining', false),
(7, 'Transfer', 5000.00, 'Savings Transfer', '2024-11-27', 'Internal Transfer', 'Transfer', false),
(8, 'Payment', 1800.00, 'Car Payment', '2024-11-27', 'Auto Finance', 'Automotive', false),

-- More recent high-value transactions
(9, 'Deposit', 25000.00, 'Investment Return', '2024-12-03', 'Mutual Fund Co', 'Investment', false),
(10, 'Withdrawal', 18000.00, 'Medical Expenses', '2024-12-02', 'Hospital', 'Healthcare', false),
(11, 'Transfer', 32000.00, 'Property Investment', '2024-12-01', 'Real Estate Fund', 'Investment', false),
(12, 'Deposit', 42000.00, 'Business Profit Share', '2024-11-30', 'Partnership LLC', 'Business', false),
(13, 'Payment', 28000.00, 'Tax Payment', '2024-11-29', 'IRS', 'Tax', false),
(14, 'Withdrawal', 15500.00, 'Equipment Purchase', '2024-11-28', 'Tech Supplier', 'Business', false),
(15, 'Deposit', 38000.00, 'Rental Income', '2024-11-27', 'Property Management', 'Real Estate', false),
(16, 'Transfer', 22000.00, 'Investment Diversification', '2024-11-26', 'Brokerage Firm', 'Investment', false),
(17, 'Payment', 19500.00, 'Legal Fees', '2024-11-25', 'Law Firm', 'Legal', false),
(1, 'Deposit', 55000.00, 'Year-end Bonus', '2024-11-24', 'Employer Inc', 'Salary', false);

-- Update some account balances to reflect the new transactions
UPDATE accounts SET balance = balance + 50000.00 WHERE account_id = 1;
UPDATE accounts SET balance = balance + 25000.00 WHERE account_id = 2;
UPDATE accounts SET balance = balance + 75000.00 WHERE account_id = 3;
UPDATE accounts SET balance = balance + 100000.00 WHERE account_id = 4;
UPDATE accounts SET balance = balance + 35000.00 WHERE account_id = 5;
UPDATE accounts SET balance = balance + 80000.00 WHERE account_id = 7;
UPDATE accounts SET balance = balance + 60000.00 WHERE account_id = 10;
UPDATE accounts SET balance = balance + 42000.00 WHERE account_id = 12;
UPDATE accounts SET balance = balance + 38000.00 WHERE account_id = 15;
UPDATE accounts SET balance = balance + 55000.00 WHERE account_id = 1;