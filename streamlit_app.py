"""
Streamlit Web Interface for Vanna AI Finance Demo
"""
import streamlit as st
import pandas as pd
import plotly.express as px
import plotly.graph_objects as go
import sys
import os
from datetime import datetime

# Add src to path
src_path = os.path.join(os.path.dirname(__file__), 'src')
if src_path not in sys.path:
    sys.path.insert(0, src_path)

try:
    from vanna_config import create_vanna_instance
    from training_data import get_training_data
except ImportError as e:
    st.error(f"Import error: {e}")
    st.error("Please ensure you're running from the project root directory")
    st.stop()

# Page configuration
st.set_page_config(
    page_title="Vanna AI Finance Demo",
    page_icon="🏦",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Custom CSS
st.markdown("""
<style>
    .main-header {
        font-size: 2.5rem;
        color: #1f77b4;
        text-align: center;
        margin-bottom: 2rem;
    }
    .metric-card {
        background-color: #f0f2f6;
        padding: 1rem;
        border-radius: 0.5rem;
        border-left: 4px solid #1f77b4;
    }
    .query-box {
        background-color: #f8f9fa;
        padding: 1rem;
        border-radius: 0.5rem;
        border: 1px solid #dee2e6;
        margin: 1rem 0;
    }
</style>
""", unsafe_allow_html=True)

@st.cache_resource
def initialize_vanna():
    """Initialize Vanna instance (cached)"""
    try:
        # Check if .env file exists
        if not os.path.exists('.env'):
            st.error("❌ .env file not found. Please copy .env.example to .env")
            return None
        
        vn = create_vanna_instance()
        
        # Train if not already trained
        if 'trained' not in st.session_state:
            with st.spinner("Training Vanna AI with finance domain knowledge..."):
                training_data = get_training_data()
                
                progress_bar = st.progress(0)
                total_items = len(training_data['ddl_statements']) + len(training_data['documentation']) + len(training_data['example_queries'])
                current_item = 0
                
                # Train with DDL
                for ddl in training_data['ddl_statements']:
                    vn.train(ddl=ddl)
                    current_item += 1
                    progress_bar.progress(current_item / total_items)
                
                # Train with documentation
                for doc in training_data['documentation']:
                    vn.train(documentation=doc)
                    current_item += 1
                    progress_bar.progress(current_item / total_items)
                
                # Train with examples
                for example in training_data['example_queries']:
                    vn.train(question=example['question'], sql=example['sql'])
                    current_item += 1
                    progress_bar.progress(current_item / total_items)
                
                progress_bar.progress(1.0)
                st.session_state.trained = True
                st.success("✅ Training completed!")
        
        return vn
    except Exception as e:
        st.error(f"❌ Failed to initialize Vanna: {e}")
        st.error("Please check that Docker services are running: `docker-compose ps`")
        return None

def create_visualization(df, query_type="table"):
    """Create appropriate visualization based on data"""
    if df is None or df.empty:
        return None
    
    # Detect chart type based on columns
    numeric_cols = df.select_dtypes(include=['number']).columns.tolist()
    categorical_cols = df.select_dtypes(include=['object', 'category']).columns.tolist()
    
    if len(numeric_cols) >= 1 and len(categorical_cols) >= 1:
        # Bar chart for categorical vs numeric
        if len(df) <= 20:  # Reasonable number of bars
            fig = px.bar(
                df, 
                x=categorical_cols[0], 
                y=numeric_cols[0],
                title=f"{numeric_cols[0]} by {categorical_cols[0]}"
            )
            return fig
    
    if len(numeric_cols) >= 2:
        # Scatter plot for two numeric columns
        fig = px.scatter(
            df,
            x=numeric_cols[0],
            y=numeric_cols[1],
            title=f"{numeric_cols[1]} vs {numeric_cols[0]}"
        )
        return fig
    
    return None

def generate_reasoning(vn, question, sql):
    """Generate reasoning explanation for the SQL query"""
    try:
        # Try to get explanation from Vanna if available
        if hasattr(vn, 'generate_explanation'):
            explanation = vn.generate_explanation(sql)
            return f"**Query Explanation:**\n{explanation}"
        else:
            # Fallback: Create a structured reasoning explanation
            reasoning_parts = []
            
            # Analyze the question
            reasoning_parts.append(f"**Question Analysis:**\nYou asked: '{question}'")
            
            # Analyze SQL components
            sql_lower = sql.lower()
            
            if 'select' in sql_lower:
                if 'count(' in sql_lower:
                    reasoning_parts.append("**Query Type:** Counting/Aggregation query")
                elif 'sum(' in sql_lower or 'avg(' in sql_lower:
                    reasoning_parts.append("**Query Type:** Mathematical aggregation query")
                elif 'group by' in sql_lower:
                    reasoning_parts.append("**Query Type:** Grouped analysis query")
                else:
                    reasoning_parts.append("**Query Type:** Data retrieval query")
            
            if 'join' in sql_lower:
                reasoning_parts.append("**Data Sources:** Multiple tables joined for comprehensive analysis")
            
            if 'where' in sql_lower:
                reasoning_parts.append("**Filtering:** Applied conditions to focus on relevant data")
            
            if 'order by' in sql_lower:
                reasoning_parts.append("**Sorting:** Results ordered for better presentation")
            
            if 'limit' in sql_lower:
                reasoning_parts.append("**Result Limiting:** Showing top results only")
            
            return "\n\n".join(reasoning_parts)
            
    except Exception as e:
        return f"**Reasoning:** Unable to generate detailed explanation. Error: {str(e)}"

def main():
    """Main Streamlit application"""
    
    # Header
    st.markdown('<h1 class="main-header">🏦 Vanna AI Finance Demo</h1>', unsafe_allow_html=True)
    
    # Sidebar
    st.sidebar.title("🎛️ Controls")
    
    # Initialize Vanna
    vn = initialize_vanna()
    if vn is None:
        st.error("Failed to initialize Vanna AI. Please check your configuration.")
        return
    
    # Sidebar options
    mode = st.sidebar.selectbox(
        "Select Mode",
        ["🎯 Demo Queries", "💬 Interactive Chat", "📊 Database Explorer"]
    )
    
    if mode == "🎯 Demo Queries":
        st.header("🎯 Pre-built Demo Queries")
        st.write("Explore our finance database with these example queries:")
        
        demo_queries = {
            "Top Customers by Balance": "Who are the top 10 customers by total account balance?",
            "Suspicious Transactions": "Show me all suspicious transactions in the last 30 days",
            "Customer Lifetime Value": "Show customer lifetime value analysis for our top customers",
            "Transaction Patterns": "Analyze transaction patterns by customer segment over the last 6 months",
            "Churn Risk Analysis": "Find customers at risk of churn based on account activity",
            "Branch Performance": "Calculate branch performance metrics including customer counts and revenue",
            "High-Value Transactions": "Show me recent transactions over $10000",
            "Monthly Revenue Trends": "What are our monthly revenue trends from account fees?",
            "Credit Score Distribution": "What's the credit score distribution by customer type?",
            "Seasonal Spending Patterns": "Show seasonal spending patterns in the last 6 months"
        }
        
        selected_query = st.selectbox("Choose a demo query:", list(demo_queries.keys()))
        
        # Add reasoning toggle before generation
        show_reasoning = st.checkbox("🧠 Show AI Reasoning", key=f"reasoning_{selected_query}")
        
        if st.button("🚀 Generate Query", type="primary"):
            question = demo_queries[selected_query]
            
            with st.spinner(f"Generating SQL for: {question}"):
                try:
                    # Generate SQL
                    sql = vn.generate_sql(question)
                    
                    # Display SQL
                    st.subheader("📝 Generated SQL")
                    st.code(sql, language="sql")
                    
                    # Show reasoning if enabled
                    if show_reasoning:
                        with st.expander("🔍 AI Reasoning Process", expanded=True):
                            reasoning = generate_reasoning(vn, question, sql)
                            st.markdown(reasoning)
                    
                    # Security warning
                    st.warning("⚠️ **Security Notice**: This query contains sensitive financial data. Please review the SQL before execution.")
                    
                    # Store SQL in session state for execution
                    st.session_state[f'generated_sql_{selected_query}'] = sql
                    
                except Exception as e:
                    st.error(f"❌ Error generating query: {e}")
        
        # Show execute button if SQL is generated
        if f'generated_sql_{selected_query}' in st.session_state:
            st.markdown("---")
            col1, col2 = st.columns([1, 1])
            
            with col1:
                if st.button("✅ Execute Query", type="secondary"):
                    sql = st.session_state[f'generated_sql_{selected_query}']
                    
                    with st.spinner("Executing query..."):
                        try:
                            # Execute SQL
                            result = vn.run_sql(sql)
                            
                            if result is not None and not result.empty:
                                st.subheader("📊 Results")
                                
                                # Display metrics if applicable
                                if len(result) == 1 and len(result.columns) == 1:
                                    st.metric(
                                        label=result.columns[0],
                                        value=result.iloc[0, 0]
                                    )
                                else:
                                    # Display table
                                    st.dataframe(result, use_container_width=True)
                                    
                                    # Try to create visualization
                                    fig = create_visualization(result)
                                    if fig:
                                        st.plotly_chart(fig, use_container_width=True)
                                
                                st.success(f"✅ Query executed successfully! {len(result)} rows returned.")
                            else:
                                st.warning("No results returned.")
                                
                        except Exception as e:
                            st.error(f"❌ Error executing query: {e}")
            
            with col2:
                if st.button("❌ Cancel", type="secondary"):
                    del st.session_state[f'generated_sql_{selected_query}']
                    st.rerun()
    
    elif mode == "💬 Interactive Chat":
        st.header("💬 Interactive Chat")
        st.write("Ask questions about the finance data in natural language:")
        
        # Global reasoning toggle for chat
        show_reasoning_global = st.checkbox("🧠 Show AI Reasoning for all responses", key="global_reasoning_toggle")
        
        # Chat interface
        if "messages" not in st.session_state:
            st.session_state.messages = []
        
        # Display chat messages
        for message in st.session_state.messages:
            with st.chat_message(message["role"]):
                st.markdown(message["content"])
                if "sql" in message:
                    st.code(message["sql"], language="sql")
                if "reasoning" in message and show_reasoning_global:
                    with st.expander("🔍 AI Reasoning Process", expanded=True):
                        st.markdown(message["reasoning"])
                if "data" in message and message["data"] is not None:
                    st.dataframe(message["data"])
        
        # Chat input
        if prompt := st.chat_input("Ask a question about the finance data..."):
            # Add user message
            st.session_state.messages.append({"role": "user", "content": prompt})
            
            with st.chat_message("user"):
                st.markdown(prompt)
            
            # Generate response
            with st.chat_message("assistant"):
                with st.spinner("Generating SQL..."):
                    try:
                        sql = vn.generate_sql(prompt)
                        reasoning = generate_reasoning(vn, prompt, sql)
                        
                        response = "I've generated a SQL query for your question. Please review it before execution:"
                        st.markdown(response)
                        
                        st.code(sql, language="sql")
                        
                        # Show reasoning if global toggle is enabled
                        if show_reasoning_global:
                            with st.expander("🔍 AI Reasoning Process", expanded=True):
                                st.markdown(reasoning)
                        
                        st.warning("⚠️ **Security Notice**: This query contains sensitive financial data. Please review the SQL before execution.")
                        
                        # Store SQL and prompt for potential execution
                        query_id = f"chat_query_{len(st.session_state.messages)}"
                        st.session_state[f'pending_sql_{query_id}'] = sql
                        st.session_state[f'pending_prompt_{query_id}'] = prompt
                        
                        # Add buttons for execution
                        col1, col2 = st.columns([1, 1])
                        
                        with col1:
                            if st.button("✅ Execute Query", key=f"exec_{query_id}", type="secondary"):
                                with st.spinner("Executing query..."):
                                    try:
                                        result = vn.run_sql(sql)
                                        
                                        if result is not None and not result.empty:
                                            exec_response = f"✅ Query executed successfully! Found {len(result)} results."
                                            st.success(exec_response)
                                            st.dataframe(result)
                                            
                                            # Add to messages
                                            st.session_state.messages.append({
                                                "role": "assistant",
                                                "content": f"{response}\n\n{exec_response}",
                                                "sql": sql,
                                                "reasoning": reasoning,
                                                "data": result
                                            })
                                        else:
                                            exec_response = "No results returned from the query."
                                            st.warning(exec_response)
                                            
                                            st.session_state.messages.append({
                                                "role": "assistant",
                                                "content": f"{response}\n\n{exec_response}",
                                                "sql": sql,
                                                "reasoning": reasoning,
                                                "data": None
                                            })
                                        
                                        # Clean up session state
                                        if f'pending_sql_{query_id}' in st.session_state:
                                            del st.session_state[f'pending_sql_{query_id}']
                                        if f'pending_prompt_{query_id}' in st.session_state:
                                            del st.session_state[f'pending_prompt_{query_id}']
                                        
                                        st.rerun()
                                        
                                    except Exception as e:
                                        error_msg = f"❌ Error executing query: {e}"
                                        st.error(error_msg)
                        
                        with col2:
                            if st.button("❌ Cancel", key=f"cancel_{query_id}", type="secondary"):
                                # Clean up session state
                                if f'pending_sql_{query_id}' in st.session_state:
                                    del st.session_state[f'pending_sql_{query_id}']
                                if f'pending_prompt_{query_id}' in st.session_state:
                                    del st.session_state[f'pending_prompt_{query_id}']
                                
                                cancel_response = "Query cancelled."
                                st.info(cancel_response)
                                
                                st.session_state.messages.append({
                                    "role": "assistant",
                                    "content": f"{response}\n\n{cancel_response}",
                                    "sql": sql,
                                    "reasoning": reasoning,
                                    "data": None
                                })
                                
                                st.rerun()
                        
                        # If no action taken yet, just add the initial response
                        if f'pending_sql_{query_id}' in st.session_state:
                            st.session_state.messages.append({
                                "role": "assistant",
                                "content": response,
                                "sql": sql,
                                "reasoning": reasoning,
                                "data": None
                            })
                            
                    except Exception as e:
                        error_msg = f"I encountered an error generating the SQL: {e}"
                        st.error(error_msg)
                        st.session_state.messages.append({
                            "role": "assistant",
                            "content": error_msg
                        })
    
    elif mode == "📊 Database Explorer":
        st.header("📊 Database Schema Explorer")
        
        try:
            schema = vn.get_database_schema()
            if schema is not None:
                # Group by table
                tables = schema['TABLE_NAME'].unique()
                
                st.write(f"**Database:** {schema['TABLE_SCHEMA'].iloc[0] if not schema.empty else 'FinanceDemo'}")
                st.write(f"**Tables:** {len(tables)}")
                
                # Table selector
                selected_table = st.selectbox("Select a table to explore:", tables)
                
                if selected_table:
                    table_schema = schema[schema['TABLE_NAME'] == selected_table]
                    
                    col1, col2 = st.columns([2, 1])
                    
                    with col1:
                        st.subheader(f"📋 {selected_table} Schema")
                        
                        # Display schema
                        schema_display = table_schema[['COLUMN_NAME', 'DATA_TYPE', 'IS_NULLABLE']].copy()
                        schema_display.columns = ['Column', 'Data Type', 'Nullable']
                        st.dataframe(schema_display, use_container_width=True)
                    
                    with col2:
                        st.subheader("📈 Quick Stats")
                        
                        # Get sample data
                        try:
                            sample_query = f"SELECT * FROM {selected_table} LIMIT 5"
                            sample_data = vn.run_sql(sample_query)
                            
                            if sample_data is not None:
                                st.metric("Columns", len(table_schema))
                                st.metric("Sample Rows", len(sample_data))
                                
                                st.subheader("🔍 Sample Data")
                                st.dataframe(sample_data, use_container_width=True)
                        except Exception as e:
                            st.error(f"Could not fetch sample data: {e}")
            else:
                st.error("Could not retrieve database schema.")
                
        except Exception as e:
            st.error(f"Error exploring database: {e}")
    
    # Footer
    st.sidebar.markdown("---")
    st.sidebar.markdown("**🏦 Vanna AI Finance Demo**")
    st.sidebar.markdown("Powered by Vanna AI + Qdrant + Ollama")
    
    # Status indicators
    st.sidebar.markdown("### 🔧 System Status")
    try:
        # Test database connection
        test_query = "SELECT COUNT(*) as customer_count FROM Customers"
        result = vn.run_sql(test_query)
        if result is not None:
            st.sidebar.success("✅ Database Connected")
            st.sidebar.metric("Total Customers", result.iloc[0, 0])
        else:
            st.sidebar.error("❌ Database Error")
    except:
        st.sidebar.error("❌ Database Disconnected")

if __name__ == "__main__":
    main()