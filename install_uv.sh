#!/bin/bash

# Install uv package manager for faster Python package installation

echo "📦 Installing uv - Fast Python Package Manager"
echo "============================================="

# Check if uv is already installed
if command -v uv &> /dev/null; then
    echo "✅ uv is already installed!"
    uv --version
    exit 0
fi

# Install uv
echo "🔧 Installing uv..."
curl -LsSf https://astral.sh/uv/install.sh | sh

# Source the shell configuration to make uv available
if [ -f "$HOME/.cargo/env" ]; then
    source "$HOME/.cargo/env"
fi

# Check if installation was successful
if command -v uv &> /dev/null; then
    echo "✅ uv installed successfully!"
    uv --version
    echo ""
    echo "Benefits of uv:"
    echo "• 10-100x faster than pip"
    echo "• Better dependency resolution"
    echo "• Built-in virtual environment management"
    echo "• Compatible with pip and requirements.txt"
    echo ""
    echo "Usage:"
    echo "• Create venv: uv venv"
    echo "• Install packages: uv pip install -r requirements.txt"
    echo "• Run scripts: uv run script.py"
else
    echo "❌ uv installation failed"
    echo "You can still use pip, but uv is recommended for faster installation"
    exit 1
fi