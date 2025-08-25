#!/bin/bash

# Vanna AI Finance Demo - Quick Start Script

echo "🚀 Vanna AI Finance Demo - Quick Start"
echo "====================================="

# Check if we're in the right directory
if [ ! -f "docker-compose.yml" ]; then
    echo "❌ Please run this script from the vanna-finance-demo directory"
    exit 1
fi

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
fi

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker Desktop."
    exit 1
fi

# Start Docker services
echo "🐳 Starting Docker services..."
docker-compose up -d

# Wait for services to be ready
echo "⏳ Waiting for services to start..."
sleep 10

# Check if Python virtual environment exists
if [ ! -d "venv" ]; then
    if command -v uv &> /dev/null; then
        echo "🐍 Creating Python virtual environment with uv..."
        uv venv venv
    else
        echo "🐍 Creating Python virtual environment with python..."
        python3 -m venv venv
    fi
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install/upgrade dependencies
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

# Wait a bit more for database to be fully ready
echo "⏳ Waiting for database initialization..."
sleep 20

# Test the setup
echo "🧪 Testing setup..."
python test_setup.py

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 Setup completed successfully!"
    echo ""
    echo "Choose how to run the demo:"
    echo "1. Web Interface (Recommended)"
    echo "2. Command Line Interface"
    echo "3. Run Tests Only"
    echo ""
    
    read -p "Enter your choice (1-3): " choice
    
    case $choice in
        1)
            echo "🌐 Starting Streamlit web interface..."
            echo "Opening http://localhost:8501 in your browser..."
            sleep 2
            open http://localhost:8501 2>/dev/null || echo "Please open http://localhost:8501 in your browser"
            streamlit run streamlit_app.py --server.port 8501 --server.address 0.0.0.0
            ;;
        2)
            echo "💻 Starting CLI interface..."
            python src/demo.py
            ;;
        3)
            echo "✅ Tests completed. Setup is ready!"
            ;;
        *)
            echo "Invalid choice. You can manually run:"
            echo "• Web interface: streamlit run streamlit_app.py"
            echo "• CLI interface: python src/demo.py"
            ;;
    esac
else
    echo ""
    echo "❌ Setup test failed. Please check the errors above."
    echo ""
    echo "Common solutions:"
    echo "• Wait longer for services: sleep 30 && python test_setup.py"
    echo "• Check Docker services: docker-compose ps"
    echo "• View service logs: docker-compose logs"
    echo "• Restart services: docker-compose down && docker-compose up -d"
fi