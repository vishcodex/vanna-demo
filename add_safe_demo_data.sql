-- Safely add more demo data starting from the next available IDs

-- Add more transactions to existing accounts for better demo scenarios
DO $$
DECLARE
    account_record RECORD;
    i INT;
    amount DECIMAL(10,2);
    trans_date DATE;
BEGIN
    -- Add more diverse transactions to existing accounts
    FOR account_record IN SELECT account_id, account_type FROM Accounts LOOP
        -- Add 5-15 more transactions per account
        FOR i IN 1..(5 + (RANDOM() * 10)::INT) LOOP
            trans_date := CURRENT_DATE - (RANDOM() * 60)::INT;
            
            CASE account_record.account_type
                WHEN 'Checking' THEN
                    IF RANDOM() > 0.4 THEN
                        -- Deposits
                        amount := 500.00 + (RANDOM() * 2500);
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 'Deposit', amount, trans_date, 
                         CASE (RANDOM() * 4)::INT
                             WHEN 0 THEN 'Salary Deposit'
                             WHEN 1 THEN 'Freelance Payment'
                             WHEN 2 THEN 'Investment Return'
                             ELSE 'Other Income'
                         END, 'Direct Deposit', 'Income');
                    ELSE
                        -- Payments
                        amount := -(25.00 + (RANDOM() * 400));
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location) VALUES
                        (account_record.account_id, 'Payment', amount, trans_date,
                         CASE (RANDOM() * 6)::INT
                             WHEN 0 THEN 'Grocery Shopping'
                             WHEN 1 THEN 'Gas Station'
                             WHEN 2 THEN 'Restaurant'
                             WHEN 3 THEN 'Online Shopping'
                             WHEN 4 THEN 'Utility Bill'
                             ELSE 'Entertainment'
                         END,
                         CASE (RANDOM() * 6)::INT
                             WHEN 0 THEN 'Whole Foods Market'
                             WHEN 1 THEN 'Shell Gas Station'
                             WHEN 2 THEN 'Local Restaurant'
                             WHEN 3 THEN 'Amazon.com'
                             WHEN 4 THEN 'Electric Company'
                             ELSE 'Movie Theater'
                         END,
                         CASE (RANDOM() * 6)::INT
                             WHEN 0 THEN 'Grocery'
                             WHEN 1 THEN 'Gas'
                             WHEN 2 THEN 'Restaurant'
                             WHEN 3 THEN 'E-commerce'
                             WHEN 4 THEN 'Utilities'
                             ELSE 'Entertainment'
                         END, 'Various Cities');
                    END IF;
                    
                WHEN 'Savings' THEN
                    -- Mostly deposits and interest
                    IF RANDOM() > 0.8 THEN
                        amount := 5.00 + (RANDOM() * 25);
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 'Interest', amount, trans_date, 'Monthly Interest', 'Bank Interest', 'Interest');
                    ELSE
                        amount := 100.00 + (RANDOM() * 1500);
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 'Deposit', amount, trans_date, 'Savings Deposit', 'Transfer from Checking', 'Transfer');
                    END IF;
                    
                WHEN 'Investment' THEN
                    IF RANDOM() > 0.6 THEN
                        -- Investment gains/losses
                        amount := -500.00 + (RANDOM() * 2000);
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 
                         CASE WHEN amount > 0 THEN 'Deposit' ELSE 'Withdrawal' END,
                         amount, trans_date, 
                         CASE WHEN amount > 0 THEN 'Investment Gain' ELSE 'Investment Loss' END,
                         'Portfolio Management', 'Investment');
                    ELSE
                        -- Management fees
                        amount := -(15.00 + (RANDOM() * 35));
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 'Fee', amount, trans_date, 'Management Fee', 'Investment Advisor', 'Fee');
                    END IF;
                    
                WHEN 'Credit' THEN
                    -- Credit card transactions
                    amount := -(20.00 + (RANDOM() * 250));
                    INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location) VALUES
                    (account_record.account_id, 'Payment', amount, trans_date,
                     CASE (RANDOM() * 5)::INT
                         WHEN 0 THEN 'Online Purchase'
                         WHEN 1 THEN 'Retail Shopping'
                         WHEN 2 THEN 'Restaurant'
                         WHEN 3 THEN 'Travel Expense'
                         ELSE 'Subscription Service'
                     END,
                     CASE (RANDOM() * 5)::INT
                         WHEN 0 THEN 'Amazon'
                         WHEN 1 THEN 'Target'
                         WHEN 2 THEN 'Starbucks'
                         WHEN 3 THEN 'Airline'
                         ELSE 'Netflix'
                     END, 'Credit Card', 'Various');
            END CASE;
        END LOOP;
    END LOOP;
END $$;

-- Add some high-value transactions for better analytics
INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, is_suspicious) VALUES
-- Large legitimate business transactions
((SELECT account_id FROM Accounts WHERE account_type = 'Checking' AND customer_id IN (SELECT customer_id FROM Customers WHERE customer_type = 'Business') LIMIT 1), 
 'Deposit', 75000.00, CURRENT_DATE - 5, 'Large Contract Payment', 'Major Client Corp', 'Business', FALSE),

-- Suspicious large cash withdrawal
((SELECT account_id FROM Accounts WHERE account_type = 'Checking' LIMIT 1 OFFSET 3), 
 'Withdrawal', -18000.00, CURRENT_DATE - 3, 'Large Cash Withdrawal', 'Bank Branch', 'Cash', TRUE),

-- Suspicious international transfer
((SELECT account_id FROM Accounts WHERE account_type = 'Checking' LIMIT 1 OFFSET 5), 
 'Transfer', -22000.00, CURRENT_DATE - 2, 'International Wire Transfer', 'Offshore Bank', 'Transfer', TRUE),

-- Large investment deposit
((SELECT account_id FROM Accounts WHERE account_type = 'Investment' LIMIT 1), 
 'Deposit', 45000.00, CURRENT_DATE - 7, 'Quarterly Investment', 'Investment Fund', 'Investment', FALSE);

-- Add some monthly recurring transactions to show patterns
DO $$
DECLARE
    account_record RECORD;
    month_offset INT;
BEGIN
    -- Add monthly salary deposits for checking accounts
    FOR account_record IN SELECT account_id, customer_id FROM Accounts WHERE account_type = 'Checking' LOOP
        FOR month_offset IN 1..6 LOOP
            INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
            (account_record.account_id, 'Deposit', 
             CASE 
                 WHEN account_record.customer_id IN (SELECT customer_id FROM Customers WHERE customer_type = 'Premium') 
                 THEN 8000.00 + (RANDOM() * 4000)
                 WHEN account_record.customer_id IN (SELECT customer_id FROM Customers WHERE customer_type = 'Business') 
                 THEN 12000.00 + (RANDOM() * 8000)
                 ELSE 3500.00 + (RANDOM() * 2000)
             END,
             CURRENT_DATE - INTERVAL '1 month' * month_offset,
             'Monthly Salary', 'Employer Payroll', 'Salary');
             
            -- Monthly utility payments
            INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location) VALUES
            (account_record.account_id, 'Payment', 
             -(120.00 + (RANDOM() * 80)),
             CURRENT_DATE - INTERVAL '1 month' * month_offset + INTERVAL '10 days',
             'Utility Payment', 'Electric & Gas Company', 'Utilities', 'Various');
        END LOOP;
    END LOOP;
END $$;

-- Update account balances to reflect all the new transactions
UPDATE Accounts SET balance = (
    SELECT COALESCE(
        balance + COALESCE(SUM(t.amount), 0), 
        balance
    )
    FROM Transactions t 
    WHERE t.account_id = Accounts.account_id 
    AND t.transaction_date >= CURRENT_DATE - INTERVAL '30 days'
);

-- Add some seasonal spending patterns (holiday shopping)
INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location)
SELECT 
    a.account_id,
    'Payment',
    -(200.00 + (RANDOM() * 800)),
    CURRENT_DATE - (RANDOM() * 60)::INT,
    'Holiday Shopping',
    CASE (RANDOM() * 4)::INT
        WHEN 0 THEN 'Best Buy'
        WHEN 1 THEN 'Macy''s'
        WHEN 2 THEN 'Target'
        ELSE 'Amazon'
    END,
    'Retail',
    'Various Malls'
FROM Accounts a
WHERE a.account_type IN ('Checking', 'Credit')
AND RANDOM() > 0.7;

-- Final summary
SELECT 
    'Updated Data Summary' as info,
    (SELECT COUNT(*) FROM Customers) as customers,
    (SELECT COUNT(*) FROM Accounts) as accounts,
    (SELECT COUNT(*) FROM Transactions) as transactions,
    (SELECT COUNT(*) FROM Products) as products,
    (SELECT COUNT(*) FROM Transactions WHERE is_suspicious = TRUE) as suspicious_transactions;