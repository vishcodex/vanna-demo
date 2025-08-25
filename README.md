# Vanna AI Finance Demo

A comprehensive demonstration of Vanna AI's capabilities using a realistic finance dataset with SQL Server and Qdrant vector store.

## Architecture

- **Database**: PostgreSQL with finance-related tables
- **Vector Store**: Qdrant for embeddings and context retrieval
- **LLM**: OpenRouter with Claude 3.5 Sonnet (cloud-based)
- **Framework**: Vanna AI for RAG-powered SQL generation

## Features

- Natural language to SQL conversion
- Financial data analysis queries
- Customer analytics
- Transaction pattern analysis
- Revenue and profit reporting
- Risk assessment queries

## Quick Start

```bash
# Start infrastructure
docker-compose up -d

# Install dependencies
pip install -r requirements.txt

# Run the demo
python demo.py
```

## Demo Scenarios

1. **Customer Analytics**: "Who are our top 10 customers by revenue?"
2. **Transaction Analysis**: "Show me suspicious transactions over $10,000"
3. **Revenue Reporting**: "What's our monthly revenue trend for 2024?"
4. **Risk Assessment**: "Find customers with declining account balances"
5. **Product Performance**: "Which financial products generate the most profit?"
## Get
ting Started

### Prerequisites

- Docker and Docker Compose
- Python 3.8+
- Git
- OpenRouter API key (see [setup_openrouter.md](setup_openrouter.md))

### Installation

#### Option 1: Quick Start (Recommended)
```bash
cd vanna-finance-demo
./quick_start.sh
```

#### Option 2: Manual Setup
```bash
# 1. Setup infrastructure and dependencies
./setup.sh

# 2. Test the setup
python test_setup.py
```

**The setup will:**
- Create Python virtual environment
- Install all dependencies
- Start Docker services (PostgreSQL, Qdrant)
- Initialize the database with sample data
- Configure OpenRouter LLM access

### Running the Demo

#### Option 1: Quick Start (Interactive)
```bash
./quick_start.sh
```

#### Option 2: Web Interface
```bash
./run_streamlit.sh
# or
streamlit run streamlit_app.py
```

#### Option 3: Command Line Interface
```bash
source venv/bin/activate
python src/demo.py
```

#### Option 4: Test Setup Only
```bash
python test_setup.py
```

### Demo Features

#### 🎯 Pre-built Demo Queries
- Top customers by account balance
- Suspicious transaction detection
- Credit score analysis
- High-risk loan identification
- Product profitability analysis
- Large transaction monitoring
- Multi-account customer analysis
- Loan portfolio overview

#### 💬 Interactive Chat
- Ask questions in natural language
- Real-time SQL generation
- Instant query execution
- Visual data exploration

#### 📊 Database Explorer
- Browse database schema
- View table structures
- Sample data preview
- Quick statistics

### Sample Questions You Can Ask

**Customer Analytics:**
- "Who are our top 10 customers by revenue?"
- "Show me premium customers with high credit scores"
- "Find customers who joined in the last 6 months"

**Transaction Analysis:**
- "What are the largest transactions this month?"
- "Show me all suspicious transactions"
- "Find unusual spending patterns"

**Risk Assessment:**
- "Which customers have declining balances?"
- "Show me high-risk loan customers"
- "Find accounts with suspicious activity"

**Business Intelligence:**
- "What's our most profitable product?"
- "Show me revenue by customer type"
- "Which branches have the highest assets?"

### Architecture Details

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   PostgreSQL    │    │   Vanna AI       │    │   Qdrant        │
│   Port: 5432    │◄──►│   (RAG Engine)   │◄──►│   Port: 6333    │
│                 │    │                  │    │                 │
│ • 15 Customers  │    │ • Ollama LLM     │    │ • Vector Store  │
│ • 16 Accounts   │    │ • Training Data  │    │ • Embeddings    │
│ • 100+ Trans.   │    │ • SQL Generation │    │ • Context       │
│ • 8 Products    │    │                  │    │                 │
│ • 6 Loans       │    │                  │    │                 │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                                │
                                ▼
                       ┌─────────────────┐
                       │   Streamlit     │
                       │   Port: 8501    │
                       │                 │
                       │ • Web Interface │
                       │ • Visualizations│
                       │ • Chat UI       │
                       └─────────────────┘
```

### Database Schema

**Customers Table:**
- customer_id, name, email, customer_type
- credit_score, annual_income, registration_date
- address, city, state, country

**Accounts Table:**
- account_id, customer_id, account_number
- account_type, balance, credit_limit
- interest_rate, status, branch_code

**Transactions Table:**
- transaction_id, account_id, amount
- transaction_type, transaction_date
- merchant_name, location, is_suspicious

**Products Table:**
- product_id, product_name, category
- base_fee, interest_rate, profit_margin
- minimum_balance, maximum_limit

**Loans Table:**
- loan_id, customer_id, loan_type
- principal_amount, interest_rate
- outstanding_balance, status

### Troubleshooting

**Installation Issues (psycopg2 build errors):**
```bash
# Fix installation with alternative packages
./fix_installation.sh
```

**Services not starting:**
```bash
# Check Docker services
docker-compose ps

# View logs
docker-compose logs postgres
docker-compose logs qdrant
docker-compose logs ollama

# Restart services
docker-compose down
docker-compose up -d
```

**Database connection issues:**
```bash
# Test PostgreSQL connection
docker exec finance-postgres pg_isready -U postgres -d FinanceDemo
```

**Ollama model issues:**
```bash
# Download model manually
docker exec finance-ollama ollama pull codellama:7b

# List available models
docker exec finance-ollama ollama list
```

### Customization

**Adding New Training Data:**
Edit `src/training_data.py` to add:
- New DDL statements
- Business documentation
- Example queries

**Changing LLM Model:**
Modify `.env` file:
```
OLLAMA_MODEL=llama2:7b
# or
OLLAMA_MODEL=mistral:7b
```

**Using OpenAI Instead:**
Update `src/vanna_config.py` to use OpenAI instead of Ollama.

### Stopping the Demo

```bash
# Stop Streamlit (Ctrl+C in terminal)
# Stop Docker services
docker-compose down

# Remove volumes (optional - will delete data)
docker-compose down -v
```

### Next Steps

After testing this Vanna AI demo, you can:
1. Explore WrenAI with the same dataset
2. Compare the two approaches
3. Customize for your specific use case
4. Deploy to production environment

---

**🎉 Enjoy exploring your data with natural language queries!**