#!/bin/bash

# Run Streamlit Web Interface for Vanna AI Finance Demo

echo "🌐 Starting Vanna AI Finance Demo Web Interface"
echo "=============================================="

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment not found. Please run setup.sh first."
    exit 1
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Check if services are running
echo "🔍 Checking Docker services..."
if ! docker ps | grep -q "finance-postgres"; then
    echo "❌ PostgreSQL container is not running. Please start services:"
    echo "   docker-compose up -d"
    exit 1
fi

# Note: ChromaDB is local, no container check needed

# Note: Ollama check removed - now using OpenRouter (cloud-based)

echo "✅ All services are running!"

# Start Streamlit
echo "🚀 Starting Streamlit web interface..."
echo ""
echo "The web interface will open at: http://localhost:8501"
echo "Press Ctrl+C to stop the server"
echo ""

streamlit run streamlit_app.py --server.port 8501 --server.address 0.0.0.0