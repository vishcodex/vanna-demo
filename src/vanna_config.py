"""
Vanna AI Configuration for Finance Demo
"""
import os
from typing import Optional
from dotenv import load_dotenv
from vanna.base import VannaBase
from vanna.chromadb import ChromaDB_VectorStore
from vanna.openai import OpenAI_Chat

# Load environment variables
load_dotenv()

class FinanceVanna(ChromaDB_VectorStore, OpenAI_Chat):
    """
    Custom Vanna implementation for Finance Demo
    Combines ChromaDB vector store with OpenRouter/OpenAI LLM
    """
    
    def __init__(self, config: Optional[dict] = None):
        # Initialize ChromaDB vector store (local, no server needed)
        chroma_config = {
            'path': os.getenv('CHROMA_DB_PATH', './chroma_db'),
            'collection_name': 'finance_demo'
        }
        ChromaDB_VectorStore.__init__(self, config=chroma_config)
        
        # Initialize OpenAI-compatible LLM (supports OpenRouter)
        OpenAI_Chat.__init__(self, client=self._create_openai_client(), config={'model': self._get_llm_model()})

        # Store database connection info
        self.db_config = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'port': int(os.getenv('DB_PORT', 5432)),
            'database': os.getenv('DB_NAME', 'FinanceDemo'),
            'username': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'FinanceDemo123!')
        }


    
    def _get_llm_model(self):
        """Get LLM model identifier based on available API keys"""
        if os.getenv('OPENROUTER_API_KEY'):
            return os.getenv('OPENROUTER_MODEL', 'anthropic/claude-3.5-sonnet')
        elif os.getenv('OPENAI_API_KEY'):
            return os.getenv('OPENAI_MODEL', 'gpt-4')
        else:
            return None # Should be caught by client creation

    def _create_openai_client(self):
        """Create OpenAI-compatible client for OpenRouter or OpenAI"""
        from openai import OpenAI

        # Check for OpenRouter first (recommended)
        if os.getenv('OPENROUTER_API_KEY'):
            return OpenAI(
                api_key=os.getenv('OPENROUTER_API_KEY'),
                base_url='https://openrouter.ai/api/v1'
            )
        
        # Fallback to OpenAI
        elif os.getenv('OPENAI_API_KEY'):
            return OpenAI(
                api_key=os.getenv('OPENAI_API_KEY')
            )
        
        # No API key found
        else:
            raise ValueError(
                "No LLM API key found. Please set either:\n"
                "- OPENROUTER_API_KEY (recommended)\n"
                "- OPENAI_API_KEY\n"
                "in your .env file"
            )
    
    def connect_to_database(self):
        """Connect to PostgreSQL database"""
        from sqlalchemy import create_engine
        
        # Use pg8000 driver (pure Python, no compilation needed)
        connection_string = (
            f"postgresql+pg8000://{self.db_config['username']}:{self.db_config['password']}"
            f"@{self.db_config['host']}:{self.db_config['port']}/{self.db_config['database']}"
        )
        
        try:
            self.engine = create_engine(connection_string, echo=False)
            
            # Test connection
            with self.engine.connect() as conn:
                from sqlalchemy import text
                conn.execute(text("SELECT 1"))
            print("✅ Connected to PostgreSQL database successfully!")
            return True
        except Exception as e:
            print(f"❌ Failed to connect to database: {e}")
            return False
    
    def run_sql(self, sql: str):
        """Execute SQL query and return results"""
        try:
            import pandas as pd
            df = pd.read_sql(sql, self.engine)
            return df
        except Exception as e:
            print(f"❌ Error executing SQL: {e}")
            return None
    
    def get_database_schema(self):
        """Get database schema information"""
        schema_query = """
        SELECT 
            t.table_schema as "TABLE_SCHEMA",
            t.table_name as "TABLE_NAME",
            c.column_name as "COLUMN_NAME",
            c.data_type as "DATA_TYPE",
            c.is_nullable as "IS_NULLABLE",
            c.column_default as "COLUMN_DEFAULT"
        FROM information_schema.tables t
        JOIN information_schema.columns c ON t.table_name = c.table_name
        WHERE t.table_type = 'BASE TABLE'
        AND t.table_schema = 'public'
        ORDER BY t.table_name, c.ordinal_position
        """
        return self.run_sql(schema_query)

def create_vanna_instance() -> FinanceVanna:
    """Create and configure Vanna instance"""
    vn = FinanceVanna()
    
    # Connect to database
    if not vn.connect_to_database():
        raise Exception("Failed to connect to database")
    
    # Allow LLM to see data for better query generation
    vn.allow_llm_to_see_data = True
    
    return vn