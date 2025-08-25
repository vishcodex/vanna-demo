#!/bin/bash

# Clean Restart Script for Vanna AI Finance Demo

echo "🔄 Vanna AI Finance Demo - Clean Restart"
echo "======================================="

# Stop and clean up Docker containers
echo "🛑 Stopping Docker containers..."
docker-compose down --remove-orphans

# Remove old volumes (optional - uncomment if you want fresh data)
# echo "🗑️  Removing Docker volumes..."
# docker-compose down -v

# Clean up Python environment
echo "🧹 Cleaning Python environment..."
if [ -d "venv" ]; then
    rm -rf venv
fi

# Clean up ChromaDB
echo "🗑️  Cleaning ChromaDB..."
if [ -d "chroma_db" ]; then
    rm -rf chroma_db
fi

# Create fresh virtual environment with uv
echo "🐍 Creating fresh virtual environment with uv..."
if command -v uv &> /dev/null; then
    uv venv venv
else
    echo "❌ uv not found. Please install uv first:"
    echo "   curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install dependencies with uv
echo "📦 Installing dependencies with uv..."
uv pip install -r requirements.txt

# Start Docker services
echo "🐳 Starting Docker services..."
docker-compose up -d

# Wait for services to be ready
echo "⏳ Waiting for services to start..."
sleep 15

# Check PostgreSQL
echo "🔍 Checking PostgreSQL..."
max_retries=30
retry_count=0

while [ $retry_count -lt $max_retries ]; do
    if docker exec finance-postgres pg_isready -U postgres -d FinanceDemo &> /dev/null; then
        echo "✅ PostgreSQL is ready!"
        break
    else
        retry_count=$((retry_count + 1))
        echo "⏳ Waiting for PostgreSQL... ($retry_count/$max_retries)"
        sleep 2
    fi
done

if [ $retry_count -ge $max_retries ]; then
    echo "❌ PostgreSQL failed to start"
    exit 1
fi

echo ""
echo "🎉 Clean restart completed!"
echo ""
echo "Services running:"
echo "• PostgreSQL: localhost:5432"
echo "• ChromaDB: Local file-based"
echo "• LLM: OpenRouter (cloud-based)"
echo ""
echo "Next steps:"
echo "1. Configure API key: ./configure_api_key.sh"
echo "2. Test setup: python test_setup.py"
echo "3. Run demo: ./quick_start.sh"