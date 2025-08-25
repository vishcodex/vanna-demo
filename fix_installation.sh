#!/bin/bash

# Fix Installation Issues Script

echo "🔧 Vanna AI Finance Demo - Installation Fix"
echo "=========================================="

# Check if we're in the right directory
if [ ! -f "docker-compose.yml" ]; then
    echo "❌ Please run this script from the vanna-finance-demo directory"
    exit 1
fi

# Remove existing virtual environment if it has issues
if [ -d "venv" ]; then
    echo "🗑️  Removing existing virtual environment..."
    rm -rf venv
fi

# Check if uv is available
if command -v uv &> /dev/null; then
    echo "✅ Using uv for virtual environment and package management..."
    
    # Create virtual environment with uv
    echo "🐍 Creating fresh Python virtual environment with uv..."
    uv venv venv
    
    # Activate virtual environment
    echo "🔧 Activating virtual environment..."
    source venv/bin/activate
    
    # Install dependencies with uv
    echo "📦 Installing dependencies with uv..."
    if ! uv pip install -r requirements.txt; then
        echo "⚠️  Main requirements failed, trying alternative..."
        if ! uv pip install -r requirements-alt.txt; then
            echo "⚠️  Alternative requirements failed, trying minimal..."
            uv pip install -r requirements-minimal.txt
        fi
    fi
    
else
    echo "📦 uv not found, using traditional pip approach..."
    
    # Create fresh virtual environment with Python
    echo "🐍 Creating fresh Python virtual environment..."
    python3 -m venv venv
    
    # Activate virtual environment
    echo "🔧 Activating virtual environment..."
    source venv/bin/activate
    
    # Upgrade pip and install build tools
    pip install --upgrade pip setuptools wheel
    
    # Try main requirements first
    echo "📦 Installing main requirements..."
    if ! pip install -r requirements.txt; then
        echo "⚠️  Main requirements failed, trying alternative..."
        if ! pip install -r requirements-alt.txt; then
            echo "⚠️  Alternative requirements failed, trying minimal..."
            pip install -r requirements-minimal.txt
        fi
    fi
fi

# Verify installation
echo "🧪 Verifying installation..."
if python -c "import sqlalchemy; print('✅ SQLAlchemy installed')" 2>/dev/null; then
    echo "✅ SQLAlchemy installed"
else
    echo "❌ SQLAlchemy not installed"
fi

if python -c "import pg8000; print('✅ pg8000 installed')" 2>/dev/null; then
    echo "✅ pg8000 installed"
else
    echo "❌ pg8000 not installed"
fi

if python -c "import pandas; print('✅ Pandas installed')" 2>/dev/null; then
    echo "✅ Pandas installed"
else
    echo "❌ Pandas not installed"
fi

if python -c "import streamlit; print('✅ Streamlit installed')" 2>/dev/null; then
    echo "✅ Streamlit installed"
else
    echo "❌ Streamlit not installed"
fi

if python -c "import qdrant_client; print('✅ Qdrant client installed')" 2>/dev/null; then
    echo "✅ Qdrant client installed"
else
    echo "❌ Qdrant client not installed"
fi

echo ""
echo "🎉 Installation fix completed!"
echo ""
echo "Next steps:"
echo "1. Start Docker services: docker-compose up -d"
echo "2. Test setup: python test_setup.py"
echo "3. Run demo: ./quick_start.sh"
echo ""
echo "If you still have issues, try:"
echo "• Install uv: curl -LsSf https://astral.sh/uv/install.sh | sh"
echo "• Manual install: source venv/bin/activate && pip install -r requirements-alt.txt"