#!/bin/bash

# Interactive API Key Configuration Script

echo "🔑 Vanna AI Finance Demo - API Key Setup"
echo "======================================="

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
fi

echo ""
echo "Choose your LLM provider:"
echo "1. OpenRouter (Recommended - Multiple models, cost-effective)"
echo "2. OpenAI (Direct OpenAI API)"
echo "3. Skip (configure manually later)"
echo ""

read -p "Enter your choice (1-3): " choice

case $choice in
    1)
        echo ""
        echo "🌐 OpenRouter Setup"
        echo "==================="
        echo ""
        echo "1. Visit: https://openrouter.ai/"
        echo "2. Sign up for free account"
        echo "3. Go to: https://openrouter.ai/keys"
        echo "4. Create new API key"
        echo "5. Copy the key (starts with sk-or-v1-)"
        echo ""
        
        read -p "Enter your OpenRouter API key: " api_key
        
        if [[ $api_key == sk-or-v1-* ]]; then
            # Update .env file
            sed -i.bak "s/OPENROUTER_API_KEY=.*/OPENROUTER_API_KEY=$api_key/" .env
            sed -i.bak "s/# OPENROUTER_API_KEY=/OPENROUTER_API_KEY=/" .env
            
            echo ""
            echo "✅ OpenRouter API key configured!"
            echo "Model: anthropic/claude-3.5-sonnet"
            echo ""
        else
            echo "❌ Invalid API key format. OpenRouter keys start with 'sk-or-v1-'"
            exit 1
        fi
        ;;
        
    2)
        echo ""
        echo "🤖 OpenAI Setup"
        echo "==============="
        echo ""
        echo "1. Visit: https://platform.openai.com/api-keys"
        echo "2. Create new API key"
        echo "3. Copy the key (starts with sk-)"
        echo ""
        
        read -p "Enter your OpenAI API key: " api_key
        
        if [[ $api_key == sk-* ]]; then
            # Update .env file
            sed -i.bak "s/# OPENAI_API_KEY=.*/OPENAI_API_KEY=$api_key/" .env
            
            echo ""
            echo "✅ OpenAI API key configured!"
            echo "Model: gpt-4"
            echo ""
        else
            echo "❌ Invalid API key format. OpenAI keys start with 'sk-'"
            exit 1
        fi
        ;;
        
    3)
        echo ""
        echo "⏭️  Skipping API key setup"
        echo "You can configure it manually in the .env file later"
        echo ""
        ;;
        
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

echo "🧪 Testing configuration..."
python test_setup.py

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 Setup completed successfully!"
    echo ""
    echo "Ready to run:"
    echo "• Web interface: ./run_streamlit.sh"
    echo "• CLI interface: python src/demo.py"
    echo "• Quick start: ./quick_start.sh"
else
    echo ""
    echo "⚠️  Configuration test failed. Please check your API key and try again."
fi