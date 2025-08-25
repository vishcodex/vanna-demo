-- Create Finance Demo Database Schema
-- Note: Database is already created by Docker environment variable

-- Create Customers table
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_type VARCHAR(20) CHECK (customer_type IN ('Individual', 'Business', 'Premium')),
    credit_score INT CHECK (credit_score BETWEEN 300 AND 850),
    annual_income DECIMAL(15,2),
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    country VARCHAR(50) DEFAULT 'USA',
    is_active BOOLEAN DEFAULT TRUE
);

-- Create Accounts table
CREATE TABLE Accounts (
    account_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    account_type VARCHAR(20) CHECK (account_type IN ('Checking', 'Savings', 'Credit', 'Investment', 'Loan')),
    balance DECIMAL(15,2) DEFAULT 0.00,
    credit_limit DECIMAL(15,2),
    interest_rate DECIMAL(5,4),
    opening_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    closing_date TIMESTAMP,
    status VARCHAR(20) CHECK (status IN ('Active', 'Closed', 'Suspended', 'Frozen')) DEFAULT 'Active',
    branch_code VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Create Products table
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_category VARCHAR(50) CHECK (product_category IN ('Banking', 'Investment', 'Insurance', 'Loan', 'Credit Card')),
    description VARCHAR(500),
    base_fee DECIMAL(10,2),
    interest_rate DECIMAL(5,4),
    minimum_balance DECIMAL(15,2),
    maximum_limit DECIMAL(15,2),
    is_active BOOLEAN DEFAULT TRUE,
    launch_date DATE,
    profit_margin DECIMAL(5,4)
);

-- Create Transactions table
CREATE TABLE Transactions (
    transaction_id SERIAL PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type VARCHAR(20) CHECK (transaction_type IN ('Deposit', 'Withdrawal', 'Transfer', 'Payment', 'Fee', 'Interest')),
    amount DECIMAL(15,2) NOT NULL,
    balance_after DECIMAL(15,2),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(200),
    reference_number VARCHAR(50),
    merchant_name VARCHAR(100),
    merchant_category VARCHAR(50),
    location VARCHAR(100),
    is_suspicious BOOLEAN DEFAULT FALSE,
    processing_fee DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

-- Create Account_Products junction table
CREATE TABLE Account_Products (
    account_id INT,
    product_id INT,
    start_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_date TIMESTAMP,
    monthly_fee DECIMAL(10,2),
    PRIMARY KEY (account_id, product_id),
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Create Loans table
CREATE TABLE Loans (
    loan_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    loan_type VARCHAR(30) CHECK (loan_type IN ('Personal', 'Mortgage', 'Auto', 'Business', 'Student')),
    principal_amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,4) NOT NULL,
    term_months INT NOT NULL,
    monthly_payment DECIMAL(10,2),
    outstanding_balance DECIMAL(15,2),
    loan_date DATE NOT NULL,
    maturity_date DATE,
    status VARCHAR(20) CHECK (status IN ('Active', 'Paid Off', 'Default', 'Delinquent')) DEFAULT 'Active',
    collateral_value DECIMAL(15,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Create Branches table
CREATE TABLE Branches (
    branch_id SERIAL PRIMARY KEY,
    branch_code VARCHAR(10) UNIQUE NOT NULL,
    branch_name VARCHAR(100) NOT NULL,
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    phone VARCHAR(20),
    manager_name VARCHAR(100),
    opening_date DATE,
    total_assets DECIMAL(20,2),
    employee_count INT
);

-- Create indexes for better performance
CREATE INDEX IX_Customers_Email ON Customers(email);
CREATE INDEX IX_Customers_Type ON Customers(customer_type);
CREATE INDEX IX_Accounts_Customer ON Accounts(customer_id);
CREATE INDEX IX_Accounts_Type ON Accounts(account_type);
CREATE INDEX IX_Transactions_Account ON Transactions(account_id);
CREATE INDEX IX_Transactions_Date ON Transactions(transaction_date);
CREATE INDEX IX_Transactions_Type ON Transactions(transaction_type);
CREATE INDEX IX_Transactions_Suspicious ON Transactions(is_suspicious);
CREATE INDEX IX_Loans_Customer ON Loans(customer_id);
CREATE INDEX IX_Loans_Status ON Loans(status);

-- Finance Demo database schema created successfully!