# OpenRouter Setup Guide

OpenRouter provides access to multiple AI models through a single API, making it perfect for this demo.

## Why OpenRouter?

✅ **No Local Setup**: No need to download large models  
✅ **Multiple Models**: Access to Claude, GPT-4, Llama, and more  
✅ **Cost Effective**: Pay only for what you use  
✅ **Fast**: No local GPU requirements  
✅ **Reliable**: Professional API service  

## Setup Steps

### 1. Get OpenRouter API Key

1. Visit [OpenRouter.ai](https://openrouter.ai/)
2. Sign up for a free account
3. Go to [API Keys](https://openrouter.ai/keys)
4. Create a new API key
5. Copy the key (starts with `sk-or-v1-...`)

### 2. Add Credits (Optional)

- OpenRouter offers free tier with limited usage
- For extended testing, add $5-10 credits
- Most queries cost $0.001-0.01 each

### 3. Update .env File

```bash
# Edit your .env file
OPENROUTER_API_KEY=sk-or-v1-your-actual-key-here
OPENROUTER_MODEL=anthropic/claude-3.5-sonnet
```

### 4. Available Models

**Recommended for SQL Generation:**
- `anthropic/claude-3.5-sonnet` (Best for complex queries)
- `openai/gpt-4` (Reliable and accurate)
- `openai/gpt-4-turbo` (Faster, good quality)
- `meta-llama/llama-3.1-70b-instruct` (Open source, good performance)

**Budget Options:**
- `openai/gpt-3.5-turbo` (Cheapest, decent quality)
- `anthropic/claude-3-haiku` (Fast and affordable)

### 5. Test Your Setup

```bash
# Test the configuration
python test_setup.py

# If successful, run the demo
./quick_start.sh
```

## Troubleshooting

**API Key Issues:**
- Make sure key starts with `sk-or-v1-`
- Check for extra spaces or quotes
- Verify key is active in OpenRouter dashboard

**Model Not Found:**
- Check available models at [OpenRouter Models](https://openrouter.ai/models)
- Some models require approval or credits

**Rate Limits:**
- Free tier has usage limits
- Add credits for unlimited access
- Consider switching to a cheaper model

## Cost Estimation

For this demo with ~20 test queries:
- **Claude 3.5 Sonnet**: ~$0.20
- **GPT-4**: ~$0.15
- **GPT-3.5 Turbo**: ~$0.02

Very affordable for testing and demos!