"""
Training data for Vanna AI Finance Demo
"""

# DDL Statements for schema training
DDL_STATEMENTS = [
    """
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
    """,
    
    """
    CREATE TABLE Accounts (
        account_id INT IDENTITY(1,1) PRIMARY KEY,
        customer_id INT NOT NULL,
        account_number NVARCHAR(20) UNIQUE NOT NULL,
        account_type NVARCHAR(20) CHECK (account_type IN ('Checking', 'Savings', 'Credit', 'Investment', 'Loan')),
        balance DECIMAL(15,2) DEFAULT 0.00,
        credit_limit DECIMAL(15,2),
        interest_rate DECIMAL(5,4),
        opening_date DATETIME2 DEFAULT GETDATE(),
        closing_date DATETIME2,
        status NVARCHAR(20) CHECK (status IN ('Active', 'Closed', 'Suspended', 'Frozen')) DEFAULT 'Active',
        branch_code NVARCHAR(10),
        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    );
    """,
    
    """
    CREATE TABLE Transactions (
        transaction_id INT IDENTITY(1,1) PRIMARY KEY,
        account_id INT NOT NULL,
        transaction_type NVARCHAR(20) CHECK (transaction_type IN ('Deposit', 'Withdrawal', 'Transfer', 'Payment', 'Fee', 'Interest')),
        amount DECIMAL(15,2) NOT NULL,
        balance_after DECIMAL(15,2),
        transaction_date DATETIME2 DEFAULT GETDATE(),
        description NVARCHAR(200),
        reference_number NVARCHAR(50),
        merchant_name NVARCHAR(100),
        merchant_category NVARCHAR(50),
        location NVARCHAR(100),
        is_suspicious BIT DEFAULT 0,
        processing_fee DECIMAL(10,2) DEFAULT 0.00,
        FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
    );
    """,
    
    """
    CREATE TABLE Products (
        product_id INT IDENTITY(1,1) PRIMARY KEY,
        product_name NVARCHAR(100) NOT NULL,
        product_category NVARCHAR(50) CHECK (product_category IN ('Banking', 'Investment', 'Insurance', 'Loan', 'Credit Card')),
        description NVARCHAR(500),
        base_fee DECIMAL(10,2),
        interest_rate DECIMAL(5,4),
        minimum_balance DECIMAL(15,2),
        maximum_limit DECIMAL(15,2),
        is_active BIT DEFAULT 1,
        launch_date DATE,
        profit_margin DECIMAL(5,4)
    );
    """,
    
    """
    CREATE TABLE Loans (
        loan_id INT IDENTITY(1,1) PRIMARY KEY,
        customer_id INT NOT NULL,
        loan_type NVARCHAR(30) CHECK (loan_type IN ('Personal', 'Mortgage', 'Auto', 'Business', 'Student')),
        principal_amount DECIMAL(15,2) NOT NULL,
        interest_rate DECIMAL(5,4) NOT NULL,
        term_months INT NOT NULL,
        monthly_payment DECIMAL(10,2),
        outstanding_balance DECIMAL(15,2),
        loan_date DATE NOT NULL,
        maturity_date DATE,
        status NVARCHAR(20) CHECK (status IN ('Active', 'Paid Off', 'Default', 'Delinquent')) DEFAULT 'Active',
        collateral_value DECIMAL(15,2),
        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
    );
    """
]

# Business documentation for context training
BUSINESS_DOCUMENTATION = [
    """
    Finance Demo Bank Business Rules:
    
    Customer Types:
    - Individual: Regular personal banking customers
    - Business: Commercial and business banking customers  
    - Premium: High-value customers with special privileges
    
    Account Types:
    - Checking: Day-to-day transaction accounts
    - Savings: Interest-bearing deposit accounts
    - Credit: Credit card and line of credit accounts
    - Investment: Portfolio and investment management accounts
    - Loan: Loan-specific accounts for tracking payments
    
    Transaction Types:
    - Deposit: Money coming into accounts
    - Withdrawal: Money going out of accounts
    - Transfer: Money moving between accounts
    - Payment: Payments to merchants or services
    - Fee: Bank fees and charges
    - Interest: Interest earned or charged
    """,
    
    """
    Risk Management Guidelines:
    
    Suspicious Transaction Indicators:
    - Single transactions over $10,000
    - Multiple transactions just under $10,000 in short timeframe
    - Transactions to/from high-risk locations
    - Unusual merchant categories for customer profile
    - Large cash withdrawals
    
    Credit Score Ranges:
    - Excellent: 750-850
    - Good: 700-749
    - Fair: 650-699
    - Poor: 600-649
    - Bad: Below 600
    
    Customer Segmentation:
    - Premium customers: Annual income > $100,000 or account balance > $50,000
    - Business customers: Commercial accounts with business checking
    - Individual customers: Personal banking relationships
    """,
    
    """
    Financial Product Information:
    
    Interest Rates:
    - Checking accounts: 0.75% - 1.25% APY
    - Savings accounts: 1.80% - 2.00% APY
    - Investment accounts: Target 6.50% annual return
    - Personal loans: 8.50% - 12.00% APR
    - Auto loans: 4.25% - 6.50% APR
    - Mortgages: 3.75% - 5.25% APR
    - Credit cards: 16.50% - 24.99% APR
    
    Fee Structure:
    - Premium checking: $15/month
    - Basic savings: $5/month
    - Investment management: $25/month
    - Credit card annual fee: $95
    - Business checking: $25/month
    """
]

# Example SQL queries for training
EXAMPLE_QUERIES = [
    {
        "question": "Who are the top 10 customers by total account balance?",
        "sql": """
        SELECT 
            c.customer_id,
            c.first_name || ' ' || c.last_name AS customer_name,
            c.customer_type,
            SUM(a.balance) AS total_balance
        FROM Customers c
        JOIN Accounts a ON c.customer_id = a.customer_id
        WHERE a.status = 'Active'
        GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_type
        ORDER BY total_balance DESC
        LIMIT 10;
        """
    },
    
    {
        "question": "Show me all suspicious transactions in the last 30 days",
        "sql": """
        SELECT 
            t.transaction_id,
            t.transaction_date,
            c.first_name || ' ' || c.last_name AS customer_name,
            a.account_number,
            t.transaction_type,
            t.amount,
            t.description,
            t.merchant_name,
            t.location
        FROM Transactions t
        JOIN Accounts a ON t.account_id = a.account_id
        JOIN Customers c ON a.customer_id = c.customer_id
        WHERE t.is_suspicious = TRUE
        AND t.transaction_date >= CURRENT_DATE - INTERVAL '30 days'
        ORDER BY t.transaction_date DESC;
        """
    },
    
    {
        "question": "What's the monthly revenue from account fees?",
        "sql": """
        SELECT 
            EXTRACT(YEAR FROM CURRENT_DATE) AS year,
            EXTRACT(MONTH FROM CURRENT_DATE) AS month,
            SUM(ap.monthly_fee) AS monthly_fee_revenue
        FROM Account_Products ap
        JOIN Accounts a ON ap.account_id = a.account_id
        WHERE a.status = 'Active'
        GROUP BY EXTRACT(YEAR FROM CURRENT_DATE), EXTRACT(MONTH FROM CURRENT_DATE);
        """
    },
    
    {
        "question": "Find customers with declining account balances",
        "sql": """
        WITH CustomerBalances AS (
            SELECT 
                c.customer_id,
                c.first_name || ' ' || c.last_name AS customer_name,
                SUM(a.balance) AS current_balance,
                c.annual_income,
                c.credit_score
            FROM Customers c
            JOIN Accounts a ON c.customer_id = a.customer_id
            WHERE a.status = 'Active'
            GROUP BY c.customer_id, c.first_name, c.last_name, c.annual_income, c.credit_score
        )
        SELECT *
        FROM CustomerBalances
        WHERE current_balance < (annual_income * 0.1)
        AND credit_score < 700
        ORDER BY current_balance ASC;
        """
    },
    
    {
        "question": "Which financial products generate the most profit?",
        "sql": """
        SELECT 
            p.product_name,
            p.product_category,
            COUNT(ap.account_id) AS active_accounts,
            SUM(ap.monthly_fee) AS monthly_revenue,
            AVG(p.profit_margin) AS avg_profit_margin,
            SUM(ap.monthly_fee) * AVG(p.profit_margin) AS estimated_monthly_profit
        FROM Products p
        JOIN Account_Products ap ON p.product_id = ap.product_id
        JOIN Accounts a ON ap.account_id = a.account_id
        WHERE a.status = 'Active' AND p.is_active = 1
        GROUP BY p.product_name, p.product_category
        ORDER BY estimated_monthly_profit DESC;
        """
    },
    
    {
        "question": "Show customer transaction patterns by type",
        "sql": """
        SELECT 
            c.customer_type,
            t.transaction_type,
            COUNT(*) AS transaction_count,
            AVG(t.amount) AS avg_amount,
            SUM(t.amount) AS total_amount
        FROM Customers c
        JOIN Accounts a ON c.customer_id = a.customer_id
        JOIN Transactions t ON a.account_id = t.account_id
        WHERE t.transaction_date >= CURRENT_DATE - INTERVAL '90 days'
        GROUP BY c.customer_type, t.transaction_type
        ORDER BY c.customer_type, total_amount DESC;
        """
    },
    
    {
        "question": "Find high-risk loan customers",
        "sql": """
        SELECT 
            c.customer_id,
            c.first_name || ' ' || c.last_name AS customer_name,
            l.loan_type,
            l.outstanding_balance,
            l.monthly_payment,
            c.credit_score,
            c.annual_income,
            (l.monthly_payment * 12) / c.annual_income AS debt_to_income_ratio
        FROM Customers c
        JOIN Loans l ON c.customer_id = l.customer_id
        WHERE l.status = 'Active'
        AND ((l.monthly_payment * 12) / c.annual_income > 0.4 OR c.credit_score < 650)
        ORDER BY debt_to_income_ratio DESC;
        """
    },
    
    {
        "question": "Show customer lifetime value analysis",
        "sql": """
        WITH CustomerMetrics AS (
            SELECT 
                c.customer_id,
                c.first_name || ' ' || c.last_name AS customer_name,
                c.customer_type,
                c.registration_date,
                SUM(a.balance) AS total_balance,
                COUNT(a.account_id) AS account_count,
                SUM(ap.monthly_fee) AS monthly_fees,
                EXTRACT(YEAR FROM AGE(CURRENT_DATE, c.registration_date)) AS years_as_customer
            FROM Customers c
            LEFT JOIN Accounts a ON c.customer_id = a.customer_id
            LEFT JOIN Account_Products ap ON a.account_id = ap.account_id
            WHERE c.is_active = TRUE
            GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_type, c.registration_date
        )
        SELECT 
            customer_name,
            customer_type,
            total_balance,
            account_count,
            monthly_fees,
            years_as_customer,
            (monthly_fees * 12 * years_as_customer) AS estimated_lifetime_value
        FROM CustomerMetrics
        ORDER BY estimated_lifetime_value DESC
        LIMIT 15;
        """
    },
    
    {
        "question": "Analyze transaction patterns by customer segment",
        "sql": """
        SELECT 
            c.customer_type,
            DATE_TRUNC('month', t.transaction_date) AS month,
            COUNT(*) AS transaction_count,
            AVG(ABS(t.amount)) AS avg_transaction_amount,
            SUM(CASE WHEN t.amount > 0 THEN t.amount ELSE 0 END) AS total_deposits,
            SUM(CASE WHEN t.amount < 0 THEN ABS(t.amount) ELSE 0 END) AS total_withdrawals,
            COUNT(CASE WHEN t.is_suspicious THEN 1 END) AS suspicious_count
        FROM Customers c
        JOIN Accounts a ON c.customer_id = a.customer_id
        JOIN Transactions t ON a.account_id = t.account_id
        WHERE t.transaction_date >= CURRENT_DATE - INTERVAL '6 months'
        GROUP BY c.customer_type, DATE_TRUNC('month', t.transaction_date)
        ORDER BY month DESC, c.customer_type;
        """
    },
    
    {
        "question": "Find customers at risk of churn based on account activity",
        "sql": """
        WITH CustomerActivity AS (
            SELECT 
                c.customer_id,
                c.first_name || ' ' || c.last_name AS customer_name,
                c.customer_type,
                SUM(a.balance) AS total_balance,
                COUNT(t.transaction_id) AS transaction_count_90d,
                MAX(t.transaction_date) AS last_transaction_date,
                EXTRACT(DAY FROM CURRENT_DATE - MAX(t.transaction_date)) AS days_since_last_transaction
            FROM Customers c
            JOIN Accounts a ON c.customer_id = a.customer_id
            LEFT JOIN Transactions t ON a.account_id = t.account_id 
                AND t.transaction_date >= CURRENT_DATE - INTERVAL '90 days'
            WHERE c.is_active = TRUE
            GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_type
        )
        SELECT 
            customer_name,
            customer_type,
            total_balance,
            transaction_count_90d,
            last_transaction_date,
            days_since_last_transaction,
            CASE 
                WHEN days_since_last_transaction > 60 THEN 'High Risk'
                WHEN days_since_last_transaction > 30 THEN 'Medium Risk'
                ELSE 'Low Risk'
            END AS churn_risk
        FROM CustomerActivity
        WHERE days_since_last_transaction > 30 OR transaction_count_90d < 5
        ORDER BY days_since_last_transaction DESC;
        """
    },
    
    {
        "question": "Calculate branch performance metrics",
        "sql": """
        SELECT 
            b.branch_name,
            b.branch_code,
            b.city,
            COUNT(DISTINCT c.customer_id) AS total_customers,
            COUNT(DISTINCT a.account_id) AS total_accounts,
            SUM(a.balance) AS total_deposits,
            AVG(a.balance) AS avg_account_balance,
            SUM(ap.monthly_fee) AS monthly_fee_revenue,
            COUNT(CASE WHEN c.customer_type = 'Premium' THEN 1 END) AS premium_customers,
            ROUND(
                COUNT(CASE WHEN c.customer_type = 'Premium' THEN 1 END)::DECIMAL / 
                COUNT(DISTINCT c.customer_id) * 100, 2
            ) AS premium_customer_percentage
        FROM Branches b
        LEFT JOIN Accounts a ON b.branch_code = a.branch_code
        LEFT JOIN Customers c ON a.customer_id = c.customer_id
        LEFT JOIN Account_Products ap ON a.account_id = ap.account_id
        WHERE a.status = 'Active'
        GROUP BY b.branch_id, b.branch_name, b.branch_code, b.city
        ORDER BY total_deposits DESC;
        """
    }
]

def get_training_data():
    """Return all training data for Vanna"""
    return {
        'ddl_statements': DDL_STATEMENTS,
        'documentation': BUSINESS_DOCUMENTATION,
        'example_queries': EXAMPLE_QUERIES
    }