#!/bin/bash

# Vanna AI Finance Demo Setup Script

echo "🚀 Setting up Vanna AI Finance Demo"
echo "=================================="

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3 first."
    exit 1
fi

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "✅ .env file created. You can modify it if needed."
fi

# Create Python virtual environment
if command -v uv &> /dev/null; then
    echo "🐍 Creating Python virtual environment with uv..."
    uv venv venv
else
    echo "🐍 Creating Python virtual environment with python..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install Python dependencies
echo "📦 Installing Python dependencies..."
if command -v uv &> /dev/null; then
    echo "Using uv for faster package installation..."
    if ! uv pip install -r requirements.txt; then
        echo "⚠️  Trying alternative requirements..."
        uv pip install -r requirements-alt.txt
    fi
else
    echo "uv not found, using pip..."
    pip install --upgrade pip
    if ! pip install -r requirements.txt; then
        echo "⚠️  Trying alternative requirements..."
        pip install -r requirements-alt.txt
    fi
fi

# Start Docker services
echo "🐳 Starting Docker services..."
docker-compose up -d

# Wait for services to be ready
echo "⏳ Waiting for services to start..."
sleep 30

# Check if PostgreSQL is ready
echo "🔍 Checking PostgreSQL connection..."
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
    echo "❌ PostgreSQL failed to start properly"
    exit 1
fi

# Note: Ollama model download removed - now using OpenRouter
echo "🤖 LLM setup: Using OpenRouter (no model download needed)"

echo ""
echo "🎉 Setup completed successfully!"
echo ""
echo "To run the demo:"
echo "1. Activate the virtual environment: source venv/bin/activate"
echo "2. Run the demo: python src/demo.py"
echo ""
echo "To stop the services:"
echo "docker-compose down"
echo ""
echo "Services running:"
echo "• PostgreSQL: localhost:5432"
echo "• Qdrant: localhost:6333"
echo "• LLM: OpenRouter (cloud-based)"