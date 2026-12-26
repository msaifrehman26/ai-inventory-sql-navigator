import streamlit as st
import pandas as pd
from openai import OpenAI
import time
import os
import oracledb
oracledb.init_oracle_client()

# Set AI_API_KEY as an environment variable. Never write the key in the code.
AI_API_KEY = os.getenv("AI_API_KEY", "")
AI_BASE_URL = os.getenv("AI_BASE_URL", "https://api.longcat.chat/openai")
AI_MODEL = os.getenv("AI_MODEL", "LongCat-Flash-Chat")

# 2. Oracle DB Configuration 
DB_USERNAME = "hr"
DB_PASSWORD = "hr"
DB_DSN = "localhost:1521/orcl"
DB_CONNECTION_STRING = f"{DB_USERNAME}/{DB_PASSWORD}@{DB_DSN}"


# 3. Oracle Schema (for AI System Prompt)
ORACLE_SCHEMA = """
CREATE TABLE Categories ( category_id NUMBER PRIMARY KEY, category_name VARCHAR2(100) NOT NULL UNIQUE, description VARCHAR2(255) );
CREATE TABLE Suppliers ( supplier_id NUMBER PRIMARY KEY, supplier_name VARCHAR2(100) NOT NULL, contact_person VARCHAR2(100), phone VARCHAR2(20), email VARCHAR2(100), address VARCHAR2(255) );
CREATE TABLE Warehouses ( warehouse_id NUMBER PRIMARY KEY, warehouse_name VARCHAR2(100) NOT NULL UNIQUE, location VARCHAR2(255), capacity NUMBER CHECK (capacity > 0) );
CREATE TABLE Products ( product_id NUMBER PRIMARY KEY, product_name VARCHAR2(100) NOT NULL, category_id NUMBER NOT NULL REFERENCES Categories(category_id), supplier_id NUMBER NOT NULL REFERENCES Suppliers(supplier_id), unit_price NUMBER(10,2) CHECK (unit_price >= 0), reorder_level NUMBER DEFAULT 10, description VARCHAR2(255) );
CREATE TABLE Inventory ( inventory_id NUMBER PRIMARY KEY, product_id NUMBER NOT NULL REFERENCES Products(product_id), warehouse_id NUMBER NOT NULL REFERENCES Warehouses(warehouse_id), quantity_on_hand NUMBER DEFAULT 0 CHECK (quantity_on_hand >= 0), last_updated DATE DEFAULT SYSDATE, CONSTRAINT uk_inventory UNIQUE (product_id, warehouse_id) );
CREATE TABLE Purchase_Orders ( po_id NUMBER PRIMARY KEY, supplier_id NUMBER NOT NULL REFERENCES Suppliers(supplier_id), order_date DATE DEFAULT SYSDATE, expected_delivery_date DATE, status VARCHAR2(20) DEFAULT 'Pending' CHECK (status IN ('Pending', 'Received', 'Cancelled')) );
CREATE TABLE Purchase_Order_Items ( po_item_id NUMBER PRIMARY KEY, po_id NUMBER NOT NULL REFERENCES Purchase_Orders(po_id), product_id NUMBER NOT NULL REFERENCES Products(product_id), quantity_ordered NUMBER NOT NULL CHECK (quantity_ordered > 0), quantity_received NUMBER DEFAULT 0 CHECK (quantity_received >= 0), unit_cost NUMBER(10,2) CHECK (unit_cost >= 0) );
CREATE TABLE Sales_Orders ( so_id NUMBER PRIMARY KEY, customer_name VARCHAR2(100) NOT NULL, order_date DATE DEFAULT SYSDATE, status VARCHAR2(20) DEFAULT 'Placed' CHECK (status IN ('Placed', 'Shipped', 'Delivered', 'Cancelled')), shipping_address VARCHAR2(255) );
CREATE TABLE Sales_Order_Items ( so_item_id NUMBER PRIMARY KEY, so_id NUMBER NOT NULL REFERENCES Sales_Orders(so_id), product_id NUMBER NOT NULL REFERENCES Products(product_id), quantity NUMBER NOT NULL CHECK (quantity > 0), unit_price NUMBER(10,2) CHECK (unit_price >= 0) );
CREATE TABLE Inventory_Transactions ( transaction_id NUMBER PRIMARY KEY, product_id NUMBER NOT NULL REFERENCES Products(product_id), warehouse_id NUMBER NOT NULL REFERENCES Warehouses(warehouse_id), transaction_type VARCHAR2(10) CHECK (transaction_type IN ('IN', 'OUT', 'ADJUST')), quantity_change NUMBER NOT NULL, reference_id NUMBER, transaction_date DATE DEFAULT SYSDATE, notes VARCHAR2(255) );
"""

SYSTEM_PROMPT = f"""
You are an expert Oracle SQL translator for an Inventory Management system. 
Your task is to convert natural language requests into a single, correct, executable Oracle SQL query based on the provided schema. 

Adhere strictly to the SCHEMA and Oracle SQL syntax. You MUST use joins where necessary.
DO NOT include any conversational text, explanations, or markdown formatting (e.g., '```sql') in your output—return ONLY the raw SQL query.

SCHEMA:
{ORACLE_SCHEMA}
"""

# --- State Initialization ---
if 'generated_sql' not in st.session_state:
    st.session_state.generated_sql = ""
if 'query_result' not in st.session_state:
    st.session_state.query_result = None
if 'query_executed' not in st.session_state:
    st.session_state.query_executed = False

# --- Core Functions ---

@st.cache_resource
def get_ai_client():
    """Initializes the LongCat API client."""
    if not AI_API_KEY:
        st.warning("AI API Key is not set. Using a mock AI response.", icon="⚠️")
        return None
    try:
        # Initialize the OpenAI client with the custom base_url
        client = OpenAI(api_key=AI_API_KEY, base_url=AI_BASE_URL)
        return client
    except Exception as e:
        st.error(f"Error initializing AI client: {e}", icon="❌")
        return None

def translate_to_sql(prompt, client):
    """Calls the AI API to translate the prompt into SQL."""
    if not client:

        return "SELECT 'Mock Product', 100 AS UnitPrice FROM DUAL" 
    
    try:
        response = client.chat.completions.create(
            model=AI_MODEL,
            messages=[
                {"role": "system", "content": SYSTEM_PROMPT},
                {"role": "user", "content": prompt}
            ],
            max_tokens=500
        )
        # Ensure the response is stripped of any potential surrounding text/markdown
        sql = response.choices[0].message.content.strip()
        # Clean up common markdown/text patterns often returned by LLMs
        if sql.lower().startswith('```sql'):
            sql = sql[6:]
        if sql.endswith('```'):
            sql = sql[:-3]
        # Remove any hidden characters and normalize whitespace
        sql = ' '.join(sql.split())
        # Ensure proper semicolon handling
        sql = sql.strip().rstrip(';')
        # Replace smart quotes with straight quotes
        sql = sql.replace("\u201c", '"').replace("\u201d", '"').replace("\u2018", "'").replace("\u2019", "'")
        return sql
    except Exception as e:
        st.error(f"AI Translation Error: {e}", icon="❌")
        st.session_state.query_executed = False
        # Return an error SELECT statement
        error_text = str(e).replace("'", "")
        return f"SELECT 'ERROR' AS Status, 'AI Translation Failed: {error_text}' AS Message FROM DUAL"

def run_oracle_query(sql_query):
    """
    Connects to the Oracle database and executes the provided SQL query.
    Handles both SELECT (returning a DataFrame) and DML/DDL operations.
    """
    time.sleep(0.5) # Slight delay to show spinner

    # Safety check: only allow read queries
    if not sql_query.lower().lstrip().startswith(("select", "with")):
        return pd.DataFrame({'STATUS': ['ERROR'], 'MESSAGE': ['Only SELECT queries are allowed.']})
    conn = None
    cursor = None
    
    try:
        # Establish the database connection
        conn = oracledb.connect(DB_CONNECTION_STRING)
        cursor = conn.cursor()
        
        sql_lower = sql_query.lower().strip()
        
        cursor.execute(sql_query)
        
        if sql_lower.startswith(("select", "with")):
            # Handle SELECT queries
            
            # Fetch column names
            columns = [col[0] for col in cursor.description]
            
            # Fetch all rows
            rows = cursor.fetchall()
            
            # Create a DataFrame
            df = pd.DataFrame(rows, columns=columns)
            return df
            
        else:
            # Handle DML (INSERT, UPDATE, DELETE) and DDL queries
            conn.commit()
            
            rows_affected = cursor.rowcount if any(op in sql_lower for op in ('insert', 'update', 'delete')) else 0
            
            message = f"SQL statement executed successfully."
            if rows_affected > 0:
                message = f"DML statement executed successfully. Rows affected: {rows_affected}."
                
            return pd.DataFrame({'STATUS': ['SUCCESS'], 'ROWS_AFFECTED': [rows_affected], 'MESSAGE': [message]})

    except oracledb.Error as e:
        # Error handling
        error_obj, = e.args
        st.error(f"Oracle DB Error: ORA-{error_obj.code}: {error_obj.message}", icon="❌")
        # Return an error DataFrame for display
        return pd.DataFrame({'STATUS': ['ERROR'], 'ORA_CODE': [error_obj.code], 'MESSAGE': [error_obj.message]})
        
    finally:
        # Close cursor and connection gracefully
        if cursor:
            cursor.close()
        if conn:
            conn.close()

def handle_submit():
    """Handler for the 'Submit' (Translate) button."""
    if st.session_state.prompt_input:
        client = get_ai_client()
        with st.spinner("Translating natural language to Oracle SQL..."):
            sql_query = translate_to_sql(st.session_state.prompt_input, client)
            st.session_state.generated_sql = sql_query
            st.session_state.query_result = None # Clear old results
            st.session_state.query_executed = False
            st.toast("SQL query generated!", icon='🤖')
    else:
        st.warning("Please enter a natural language prompt.", icon="💡")

def handle_run():
    """Handler for the 'Run Query' button."""
    if st.session_state.generated_sql:
        with st.spinner("Executing real Oracle query..."):
            # CALLS THE REAL DB FUNCTION NOW
            df_result = run_oracle_query(st.session_state.generated_sql) 
            st.session_state.query_result = df_result
            st.session_state.query_executed = True
            st.toast("Query execution complete!", icon='✅')
    else:
        st.warning("Please generate an SQL query first.", icon="💡")


# --- Streamlit UI Layout ---

st.set_page_config(layout="wide", page_title="AI SQL Navigator", initial_sidebar_state="collapsed")

st.title("💡 AI Inventory SQL Navigator")
st.caption("Translate natural language to Oracle SQL and execute against the **live database**.")

# 1. Prompt Input Box (Top)
with st.container(border=True):
    st.subheader("1. Natural Language Prompt")
    
    # Text area for user input, linked to session state
    st.text_area(
        "Enter your query (e.g., 'Find all products with a unit price greater than $100 and their supplier names.')",
        key="prompt_input",
        height=100,
        placeholder="Enter your query here...",
    )
    
    # Submit Button (linked to the translation function)
    st.button(
        "Submit (Translate to SQL)", 
        on_click=handle_submit,
        type="primary",
        use_container_width=True
    )


# 2. SQL Query (Left) & 3. Results Display (Right)
col1, col2 = st.columns([1, 2])

with col1:
    # 2. SQL Query Box (Left)
    with st.container(border=True, height=500):
        st.subheader("2. Generated Oracle SQL")
        
        # Display the generated SQL
        st.code(st.session_state.generated_sql, language='sql', line_numbers=True)
        
        # Run Query Button (linked to the execution simulation)
        st.button(
            "Run Query (Live Execution)",
            on_click=handle_run,
            disabled=not st.session_state.generated_sql, # Disable if no SQL is present
            use_container_width=True
        )

with col2:
    # 3. Results Display (Right)
    with st.container(border=True, height=500):
        st.subheader("3. Query Results")
        
        if st.session_state.query_executed and st.session_state.query_result is not None:
            # Check if this is a status result (DML or error) or a SELECT result
            if 'STATUS' in st.session_state.query_result.columns:
                if 'ERROR' in st.session_state.query_result['STATUS'].values:
                    st.error("Query Execution FAILED! See details below.", icon="❌")
                else:
                    st.success("Query executed successfully against the live Oracle database!")
            else:
                st.success("Query executed successfully! Showing results below.")
            
            st.dataframe(st.session_state.query_result, use_container_width=True, hide_index=True)
        elif st.session_state.generated_sql and not st.session_state.query_executed:
            st.info("SQL is ready. Click 'Run Query' to execute it against the Oracle database.", icon="➡️")
        else:
            st.info("Enter a prompt and click 'Submit' to begin.", icon="👆")

# Display the Schema for reference (optional but helpful)
with st.expander("View Full Inventory Schema (Used by AI)", expanded=False):
    st.code(ORACLE_SCHEMA, language='sql')