"""
Vanna AI Finance Demo - Main Application
"""
import os
import sys
import time
from typing import List, Dict
import pandas as pd
from dotenv import load_dotenv

# Add src to path
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

from vanna_config import create_vanna_instance
from training_data import get_training_data

def setup_environment():
    """Setup environment and check dependencies"""
    load_dotenv()
    
    print("🚀 Vanna AI Finance Demo")
    print("=" * 50)
    
    # Check if .env file exists
    if not os.path.exists('.env'):
        print("⚠️  .env file not found. Please copy .env.example to .env and configure it.")
        return False
    
    return True

def wait_for_services():
    """Wait for Docker services to be ready"""
    print("⏳ Waiting for services to be ready...")
    
    # Check PostgreSQL
    import psycopg2
    max_retries = 30
    retry_count = 0
    
    while retry_count < max_retries:
        try:
            connection_string = (
                f"host={os.getenv('DB_HOST', 'localhost')} "
                f"port={os.getenv('DB_PORT', 5432)} "
                f"dbname={os.getenv('DB_NAME', 'FinanceDemo')} "
                f"user={os.getenv('DB_USER', 'postgres')} "
                f"password={os.getenv('DB_PASSWORD', 'FinanceDemo123!')}"
            )
            conn = psycopg2.connect(connection_string)
            conn.close()
            print("✅ PostgreSQL is ready!")
            break
        except:
            retry_count += 1
            print(f"⏳ Waiting for PostgreSQL... ({retry_count}/{max_retries})")
            time.sleep(2)
    
    if retry_count >= max_retries:
        print("❌ PostgreSQL is not responding. Please check Docker services.")
        return False
    
    # Check Qdrant
    try:
        from qdrant_client import QdrantClient
        client = QdrantClient(
            host=os.getenv('QDRANT_HOST', 'localhost'),
            port=int(os.getenv('QDRANT_PORT', 6333))
        )
        client.get_collections()
        print("✅ Qdrant is ready!")
    except Exception as e:
        print(f"❌ Qdrant is not ready: {e}")
        return False
    
    # Check Ollama
    try:
        import requests
        response = requests.get(f"http://{os.getenv('OLLAMA_HOST', 'localhost')}:{os.getenv('OLLAMA_PORT', 11434)}/api/tags")
        if response.status_code == 200:
            print("✅ Ollama is ready!")
        else:
            print("⚠️  Ollama is running but may need model download")
    except Exception as e:
        print(f"❌ Ollama is not ready: {e}")
        return False
    
    return True

def train_vanna(vn):
    """Train Vanna with finance domain knowledge"""
    print("\n📚 Training Vanna with finance domain knowledge...")
    
    training_data = get_training_data()
    
    # Train with DDL statements
    print("📋 Training with database schema...")
    for i, ddl in enumerate(training_data['ddl_statements'], 1):
        print(f"   Training DDL {i}/{len(training_data['ddl_statements'])}")
        vn.train(ddl=ddl)
    
    # Train with business documentation
    print("📖 Training with business documentation...")
    for i, doc in enumerate(training_data['documentation'], 1):
        print(f"   Training documentation {i}/{len(training_data['documentation'])}")
        vn.train(documentation=doc)
    
    # Train with example queries
    print("🔍 Training with example SQL queries...")
    for i, example in enumerate(training_data['example_queries'], 1):
        print(f"   Training query {i}/{len(training_data['example_queries'])}: {example['question'][:50]}...")
        vn.train(question=example['question'], sql=example['sql'])
    
    print("✅ Training completed!")

def run_demo_queries(vn):
    """Run demonstration queries"""
    print("\n🎯 Running Demo Queries")
    print("=" * 50)
    
    demo_questions = [
        "Who are the top 5 customers by total account balance?",
        "Show me all suspicious transactions in the last 30 days",
        "What's the average credit score by customer type?",
        "Which customers have loans with high debt-to-income ratios?",
        "What are the most profitable financial products?",
        "Show me recent large transactions over $5000",
        "Find customers with multiple account types",
        "What's the total outstanding loan balance by loan type?"
    ]
    
    for i, question in enumerate(demo_questions, 1):
        print(f"\n🔸 Query {i}: {question}")
        print("-" * 60)
        
        try:
            # Generate SQL
            sql = vn.generate_sql(question)
            print(f"Generated SQL:\n{sql}\n")
            
            # Execute SQL
            result = vn.run_sql(sql)
            if result is not None and not result.empty:
                print("Results:")
                print(result.to_string(index=False))
                print(f"\nRows returned: {len(result)}")
            else:
                print("No results returned or query failed.")
                
        except Exception as e:
            print(f"❌ Error processing query: {e}")
        
        print("\n" + "="*60)
        
        # Pause between queries
        if i < len(demo_questions):
            input("Press Enter to continue to next query...")

def interactive_mode(vn):
    """Interactive query mode"""
    print("\n🎮 Interactive Mode")
    print("=" * 50)
    print("Ask questions about the finance data in natural language.")
    print("Type 'quit' to exit, 'help' for examples, or 'schema' to see database structure.\n")
    
    while True:
        try:
            question = input("💬 Your question: ").strip()
            
            if question.lower() in ['quit', 'exit', 'q']:
                print("👋 Goodbye!")
                break
            
            if question.lower() == 'help':
                print("\n📝 Example questions you can ask:")
                print("• Who are the top customers by balance?")
                print("• Show me suspicious transactions")
                print("• What's the average credit score?")
                print("• Find high-risk loan customers")
                print("• Which products are most profitable?")
                print("• Show recent large transactions")
                continue
            
            if question.lower() == 'schema':
                print("\n📊 Database Schema:")
                schema = vn.get_database_schema()
                if schema is not None:
                    for table in schema['TABLE_NAME'].unique():
                        print(f"\n🔹 {table}:")
                        table_cols = schema[schema['TABLE_NAME'] == table]
                        for _, col in table_cols.iterrows():
                            print(f"   • {col['COLUMN_NAME']} ({col['DATA_TYPE']})")
                continue
            
            if not question:
                continue
            
            print(f"\n🤔 Processing: {question}")
            print("-" * 50)
            
            # Generate and execute SQL
            sql = vn.generate_sql(question)
            print(f"Generated SQL:\n{sql}\n")
            
            result = vn.run_sql(sql)
            if result is not None and not result.empty:
                print("Results:")
                print(result.to_string(index=False))
                print(f"\nRows returned: {len(result)}")
            else:
                print("No results returned or query failed.")
                
        except KeyboardInterrupt:
            print("\n👋 Goodbye!")
            break
        except Exception as e:
            print(f"❌ Error: {e}")
        
        print("\n" + "="*60)

def main():
    """Main application entry point"""
    if not setup_environment():
        return
    
    print("🔧 Checking Docker services...")
    if not wait_for_services():
        print("\n❌ Services are not ready. Please ensure Docker containers are running:")
        print("   docker-compose up -d")
        return
    
    try:
        # Create Vanna instance
        print("\n🧠 Initializing Vanna AI...")
        vn = create_vanna_instance()
        
        # Train Vanna
        train_vanna(vn)
        
        # Show menu
        while True:
            print("\n🎯 Vanna AI Finance Demo - Main Menu")
            print("=" * 50)
            print("1. Run Demo Queries")
            print("2. Interactive Mode")
            print("3. View Database Schema")
            print("4. Exit")
            
            choice = input("\nSelect an option (1-4): ").strip()
            
            if choice == '1':
                run_demo_queries(vn)
            elif choice == '2':
                interactive_mode(vn)
            elif choice == '3':
                print("\n📊 Database Schema:")
                schema = vn.get_database_schema()
                if schema is not None:
                    for table in schema['TABLE_NAME'].unique():
                        print(f"\n🔹 {table}:")
                        table_cols = schema[schema['TABLE_NAME'] == table]
                        for _, col in table_cols.iterrows():
                            print(f"   • {col['COLUMN_NAME']} ({col['DATA_TYPE']})")
            elif choice == '4':
                print("👋 Thank you for using Vanna AI Finance Demo!")
                break
            else:
                print("❌ Invalid option. Please select 1-4.")
    
    except Exception as e:
        print(f"❌ Application error: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    main()