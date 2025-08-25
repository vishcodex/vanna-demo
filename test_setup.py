#!/usr/bin/env python3
"""
Test script to verify Vanna AI Finance Demo setup
"""
import os
import sys
import time
from dotenv import load_dotenv

# Add src to path
sys.path.append(os.path.join(os.path.dirname(__file__), 'src'))

def test_environment():
    """Test environment configuration"""
    print("🔧 Testing Environment Configuration...")
    
    load_dotenv()
    
    required_vars = [
        'DB_HOST', 'DB_PORT', 'DB_NAME', 'DB_USER', 'DB_PASSWORD'
    ]
    
    # Check for at least one LLM API key
    llm_vars = ['OPENROUTER_API_KEY', 'OPENAI_API_KEY']
    has_llm_key = any(os.getenv(var) for var in llm_vars)
    
    missing_vars = []
    for var in required_vars:
        if not os.getenv(var):
            missing_vars.append(var)
    
    if missing_vars:
        print(f"❌ Missing environment variables: {', '.join(missing_vars)}")
        return False
    
    if not has_llm_key:
        print("❌ No LLM API key found (need OPENROUTER_API_KEY or OPENAI_API_KEY)")
        return False
    
    print("✅ Environment variables configured")
    return True

def test_database_connection():
    """Test PostgreSQL database connection"""
    print("🗄️  Testing Database Connection...")
    
    try:
        from sqlalchemy import create_engine, text
        
        connection_string = (
            f"postgresql+pg8000://{os.getenv('DB_USER')}:{os.getenv('DB_PASSWORD')}"
            f"@{os.getenv('DB_HOST')}:{os.getenv('DB_PORT')}/{os.getenv('DB_NAME')}"
        )
        
        engine = create_engine(connection_string)
        with engine.connect() as conn:
            result = conn.execute(text("SELECT COUNT(*) FROM Customers"))
            customer_count = result.scalar()
            print(f"✅ Database connected - {customer_count} customers found")
            return True
            
    except Exception as e:
        print(f"❌ Database connection failed: {e}")
        return False

def test_chromadb_setup():
    """Test ChromaDB vector store setup"""
    print("🔍 Testing ChromaDB Setup...")
    
    try:
        import chromadb
        import tempfile
        import shutil
        
        # Test ChromaDB initialization with temporary directory
        with tempfile.TemporaryDirectory() as temp_dir:
            client = chromadb.PersistentClient(path=temp_dir)
            collections = client.list_collections()
            print(f"✅ ChromaDB initialized - {len(collections)} collections")
        
        return True
        
    except Exception as e:
        print(f"❌ ChromaDB setup failed: {e}")
        return False

def test_llm_configuration():
    """Test LLM configuration (OpenRouter/OpenAI)"""
    print("🤖 Testing LLM Configuration...")
    
    try:
        # Check for OpenRouter API key
        if os.getenv('OPENROUTER_API_KEY'):
            print("✅ OpenRouter API key found")
            model = os.getenv('OPENROUTER_MODEL', 'anthropic/claude-3.5-sonnet')
            print(f"   Model: {model}")
            return True
        
        # Check for OpenAI API key
        elif os.getenv('OPENAI_API_KEY'):
            print("✅ OpenAI API key found")
            model = os.getenv('OPENAI_MODEL', 'gpt-4')
            print(f"   Model: {model}")
            return True
        
        else:
            print("❌ No LLM API key found")
            print("   Please set either OPENROUTER_API_KEY or OPENAI_API_KEY in .env file")
            return False
            
    except Exception as e:
        print(f"❌ LLM configuration test failed: {e}")
        return False

def test_vanna_initialization():
    """Test Vanna AI initialization"""
    print("🧠 Testing Vanna AI Initialization...")
    
    try:
        from vanna_config import create_vanna_instance
        
        vn = create_vanna_instance()
        
        # Test a simple query
        test_sql = "SELECT COUNT(*) as total_customers FROM Customers"
        result = vn.run_sql(test_sql)
        
        if result is not None and not result.empty:
            print(f"✅ Vanna AI initialized - Query executed successfully")
            return True
        else:
            print("❌ Vanna AI query execution failed")
            return False
            
    except Exception as e:
        print(f"❌ Vanna AI initialization failed: {e}")
        return False

def test_training_data():
    """Test training data availability"""
    print("📚 Testing Training Data...")
    
    try:
        from training_data import get_training_data
        
        data = get_training_data()
        
        ddl_count = len(data['ddl_statements'])
        doc_count = len(data['documentation'])
        query_count = len(data['example_queries'])
        
        print(f"✅ Training data loaded:")
        print(f"   • {ddl_count} DDL statements")
        print(f"   • {doc_count} documentation sections")
        print(f"   • {query_count} example queries")
        
        return True
        
    except Exception as e:
        print(f"❌ Training data loading failed: {e}")
        return False

def main():
    """Run all tests"""
    print("🚀 Vanna AI Finance Demo - Setup Test")
    print("=" * 50)
    
    tests = [
        test_environment,
        test_database_connection,
        test_chromadb_setup,
        test_llm_configuration,
        test_training_data,
        test_vanna_initialization
    ]
    
    passed = 0
    total = len(tests)
    
    for test in tests:
        try:
            if test():
                passed += 1
            print()
        except Exception as e:
            print(f"❌ Test failed with exception: {e}")
            print()
    
    print("=" * 50)
    print(f"📊 Test Results: {passed}/{total} tests passed")
    
    if passed == total:
        print("🎉 All tests passed! Your setup is ready.")
        print("\nNext steps:")
        print("• Run CLI demo: python src/demo.py")
        print("• Run web interface: ./run_streamlit.sh")
    else:
        print("⚠️  Some tests failed. Please check the issues above.")
        print("\nTroubleshooting:")
        print("• Ensure Docker services are running: docker-compose ps")
        print("• Check service logs: docker-compose logs [service-name]")
        print("• Verify .env file configuration")
    
    return passed == total

if __name__ == "__main__":
    success = main()
    sys.exit(0 if success else 1)