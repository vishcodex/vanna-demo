-- Add more comprehensive demo data to existing database

-- Insert additional customers (starting from ID 26 to avoid conflicts)
INSERT INTO Customers (first_name, last_name, email, phone, date_of_birth, customer_type, credit_score, annual_income, address, city, state, zip_code) VALUES
('Robert', 'Johnson', 'robert.johnson@email.com', '555-2001', '1975-04-12', 'Premium', 820, 180000.00, '100 Wall St', 'New York', 'NY', '10005'),
('Jennifer', 'Williams', 'jennifer.williams@email.com', '555-2002', '1982-08-30', 'Premium', 795, 165000.00, '200 Park Ave', 'New York', 'NY', '10166'),
('Michael', 'Brown', 'michael.brown@email.com', '555-2003', '1979-12-05', 'Premium', 785, 155000.00, '300 Madison Ave', 'New York', 'NY', '10017'),
('Sarah', 'Davis', 'sarah.davis@techcorp.com', '555-3001', '1985-06-15', 'Business', 760, 200000.00, '400 Tech Blvd', 'San Francisco', 'CA', '94105'),
('James', 'Wilson', 'james.wilson@retailco.com', '555-3002', '1978-03-22', 'Business', 740, 175000.00, '500 Commerce St', 'Chicago', 'IL', '60601'),
('Linda', 'Moore', 'linda.moore@consulting.com', '555-3003', '1983-09-18', 'Business', 770, 190000.00, '600 Business Ave', 'Boston', 'MA', '02101'),
('Kevin', 'Taylor', 'kevin.taylor@email.com', '555-4001', '1990-01-25', 'Individual', 720, 75000.00, '700 Residential Dr', 'Austin', 'TX', '73301'),
('Amanda', 'Anderson', 'amanda.anderson@email.com', '555-4002', '1988-07-14', 'Individual', 680, 62000.00, '800 Suburb Ln', 'Denver', 'CO', '80201'),
('Brian', 'Thomas', 'brian.thomas@email.com', '555-4003', '1992-11-08', 'Individual', 650, 58000.00, '900 City St', 'Seattle', 'WA', '98101'),
('Michelle', 'Jackson', 'michelle.jackson@email.com', '555-4004', '1986-05-30', 'Individual', 620, 45000.00, '1000 Town Ave', 'Portland', 'OR', '97201'),
('Daniel', 'White', 'daniel.white@email.com', '555-5001', '1995-03-12', 'Individual', 710, 68000.00, '1100 Young Prof St', 'Miami', 'FL', '33101'),
('Jessica', 'Harris', 'jessica.harris@email.com', '555-5002', '1993-08-20', 'Individual', 690, 72000.00, '1200 Millennial Ave', 'Atlanta', 'GA', '30301'),
('William', 'Martin', 'william.martin@email.com', '555-6001', '1955-12-10', 'Premium', 800, 95000.00, '1300 Retirement Rd', 'Phoenix', 'AZ', '85001'),
('Dorothy', 'Garcia', 'dorothy.garcia@email.com', '555-6002', '1960-04-25', 'Individual', 750, 85000.00, '1400 Senior St', 'Las Vegas', 'NV', '89101');

-- Get the next available account ID
DO $$
DECLARE
    next_account_id INT;
    customer_record RECORD;
BEGIN
    -- Get next account ID
    SELECT COALESCE(MAX(account_id), 0) + 1 INTO next_account_id FROM Accounts;
    
    -- Insert accounts for new customers (26-39)
    FOR customer_record IN SELECT customer_id FROM Customers WHERE customer_id >= 26 LOOP
        -- Checking account for everyone
        INSERT INTO Accounts (customer_id, account_number, account_type, balance, interest_rate, status) VALUES
        (customer_record.customer_id, 'CHK' || LPAD(customer_record.customer_id::TEXT, 6, '0') || '001', 'Checking', 
         CASE 
             WHEN customer_record.customer_id <= 28 THEN 35000.00 + (RANDOM() * 15000)  -- Premium
             WHEN customer_record.customer_id <= 31 THEN 125000.00 + (RANDOM() * 50000) -- Business
             ELSE 8000.00 + (RANDOM() * 12000) -- Individual
         END, 0.0125, 'Active');
        
        -- Savings account for most customers
        IF customer_record.customer_id != 30 AND customer_record.customer_id != 33 THEN
            INSERT INTO Accounts (customer_id, account_number, account_type, balance, interest_rate, status) VALUES
            (customer_record.customer_id, 'SAV' || LPAD(customer_record.customer_id::TEXT, 6, '0') || '001', 'Savings',
             CASE 
                 WHEN customer_record.customer_id <= 28 THEN 85000.00 + (RANDOM() * 40000)  -- Premium
                 WHEN customer_record.customer_id <= 31 THEN 50000.00 + (RANDOM() * 30000)  -- Business
                 ELSE 25000.00 + (RANDOM() * 35000) -- Individual
             END, 0.0200, 'Active');
        END IF;
        
        -- Investment accounts for premium and some business customers
        IF customer_record.customer_id <= 28 OR (customer_record.customer_id <= 31 AND RANDOM() > 0.5) THEN
            INSERT INTO Accounts (customer_id, account_number, account_type, balance, interest_rate, status) VALUES
            (customer_record.customer_id, 'INV' || LPAD(customer_record.customer_id::TEXT, 6, '0') || '001', 'Investment',
             CASE 
                 WHEN customer_record.customer_id <= 28 THEN 250000.00 + (RANDOM() * 150000) -- Premium
                 ELSE 75000.00 + (RANDOM() * 50000) -- Business
             END, 0.0650, 'Active');
        END IF;
        
        -- Credit accounts for some customers
        IF customer_record.customer_id IN (29, 31, 33, 35, 37) THEN
            INSERT INTO Accounts (customer_id, account_number, account_type, balance, credit_limit, interest_rate, status) VALUES
            (customer_record.customer_id, 'CRD' || LPAD(customer_record.customer_id::TEXT, 6, '0') || '001', 'Credit',
             -(RANDOM() * 5000), 
             CASE 
                 WHEN customer_record.customer_id <= 31 THEN 50000.00 -- Business/Premium
                 ELSE 15000.00 -- Individual
             END, 0.1650, 'Active');
        END IF;
    END LOOP;
END $$;

-- Insert diverse transactions for the new accounts
DO $$
DECLARE
    account_record RECORD;
    transaction_count INT;
    i INT;
    amount DECIMAL(10,2);
    trans_date DATE;
BEGIN
    -- Generate transactions for accounts belonging to customers 26-39
    FOR account_record IN 
        SELECT a.account_id, a.account_type, a.customer_id 
        FROM Accounts a 
        JOIN Customers c ON a.customer_id = c.customer_id 
        WHERE c.customer_id >= 26 
    LOOP
        -- Generate 10-30 transactions per account over the last 90 days
        transaction_count := 10 + (RANDOM() * 20)::INT;
        
        FOR i IN 1..transaction_count LOOP
            trans_date := CURRENT_DATE - (RANDOM() * 90)::INT;
            
            -- Different transaction patterns based on account type
            CASE account_record.account_type
                WHEN 'Checking' THEN
                    -- Mix of deposits and payments
                    IF RANDOM() > 0.3 THEN
                        -- Deposit
                        amount := 500.00 + (RANDOM() * 3000);
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 'Deposit', amount, trans_date, 
                         CASE (RANDOM() * 3)::INT
                             WHEN 0 THEN 'Salary Deposit'
                             WHEN 1 THEN 'Transfer In'
                             ELSE 'Other Deposit'
                         END,
                         'Employer Direct Deposit', 'Payroll');
                    ELSE
                        -- Payment
                        amount := -(50.00 + (RANDOM() * 500));
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location) VALUES
                        (account_record.account_id, 'Payment', amount, trans_date,
                         CASE (RANDOM() * 4)::INT
                             WHEN 0 THEN 'Grocery Shopping'
                             WHEN 1 THEN 'Gas Station'
                             WHEN 2 THEN 'Restaurant'
                             ELSE 'Online Purchase'
                         END,
                         CASE (RANDOM() * 4)::INT
                             WHEN 0 THEN 'Whole Foods'
                             WHEN 1 THEN 'Shell'
                             WHEN 2 THEN 'Local Restaurant'
                             ELSE 'Amazon'
                         END,
                         CASE (RANDOM() * 4)::INT
                             WHEN 0 THEN 'Grocery'
                             WHEN 1 THEN 'Gas'
                             WHEN 2 THEN 'Restaurant'
                             ELSE 'E-commerce'
                         END, 'Various');
                    END IF;
                    
                WHEN 'Savings' THEN
                    -- Mostly deposits and transfers
                    amount := 200.00 + (RANDOM() * 2000);
                    INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                    (account_record.account_id, 
                     CASE WHEN RANDOM() > 0.8 THEN 'Transfer' ELSE 'Deposit' END,
                     amount, trans_date, 'Savings Deposit', 'Internal Transfer', 'Transfer');
                     
                WHEN 'Investment' THEN
                    -- Investment transactions and fees
                    IF RANDOM() > 0.7 THEN
                        amount := -(10.00 + (RANDOM() * 50));
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 'Fee', amount, trans_date, 'Management Fee', 'Investment Management', 'Fee');
                    ELSE
                        amount := 1000.00 + (RANDOM() * 5000);
                        INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category) VALUES
                        (account_record.account_id, 'Deposit', amount, trans_date, 'Investment Contribution', 'Portfolio Investment', 'Investment');
                    END IF;
                    
                WHEN 'Credit' THEN
                    -- Credit card payments (negative amounts)
                    amount := -(25.00 + (RANDOM() * 300));
                    INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location) VALUES
                    (account_record.account_id, 'Payment', amount, trans_date,
                     CASE (RANDOM() * 3)::INT
                         WHEN 0 THEN 'Credit Card Purchase'
                         WHEN 1 THEN 'Online Shopping'
                         ELSE 'Service Payment'
                     END,
                     CASE (RANDOM() * 3)::INT
                         WHEN 0 THEN 'Retail Store'
                         WHEN 1 THEN 'Amazon'
                         ELSE 'Service Provider'
                     END, 'Credit Card', 'Various');
            END CASE;
        END LOOP;
    END LOOP;
END $$;

-- Add some suspicious transactions for risk analysis
INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, location, is_suspicious) 
SELECT 
    a.account_id,
    'Transfer',
    -(10000.00 + (RANDOM() * 15000)),
    CURRENT_DATE - (RANDOM() * 30)::INT,
    'Large Wire Transfer',
    'International Wire Service',
    'Transfer',
    'Offshore',
    TRUE
FROM Accounts a 
JOIN Customers c ON a.customer_id = c.customer_id 
WHERE c.customer_id IN (26, 29, 31) AND a.account_type = 'Checking'
LIMIT 3;

-- Update some account balances to reflect transaction activity
UPDATE Accounts SET balance = balance + (RANDOM() * 5000 - 2500) 
WHERE customer_id >= 26;

-- Add some recent high-value transactions for premium customers
INSERT INTO Transactions (account_id, transaction_type, amount, transaction_date, description, merchant_name, merchant_category, is_suspicious) 
SELECT 
    a.account_id,
    'Deposit',
    25000.00 + (RANDOM() * 50000),
    CURRENT_DATE - (RANDOM() * 7)::INT,
    'Large Investment Deposit',
    'Investment Firm',
    'Investment',
    FALSE
FROM Accounts a 
JOIN Customers c ON a.customer_id = c.customer_id 
WHERE c.customer_type = 'Premium' AND a.account_type = 'Investment' AND c.customer_id >= 26
LIMIT 3;

-- Summary of added data
SELECT 
    'Customers' as table_name, 
    COUNT(*) as total_records 
FROM Customers
UNION ALL
SELECT 
    'Accounts' as table_name, 
    COUNT(*) as total_records 
FROM Accounts
UNION ALL
SELECT 
    'Transactions' as table_name, 
    COUNT(*) as total_records 
FROM Transactions
UNION ALL
SELECT 
    'Products' as table_name, 
    COUNT(*) as total_records 
FROM Products;