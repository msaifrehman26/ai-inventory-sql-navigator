# AI Inventory SQL Navigator

A database management project that turns plain English questions into Oracle SQL and runs them on an inventory database.

## How it works

1. You type a question in the web page.
2. An LLM receives the question and the table definitions, and returns SQL.
3. You review the SQL and click **Run Query**.
4. The results from Oracle appear as a table.

## Files

| File | Purpose |
|---|---|
| `app.py` | Streamlit web app |
| `Inventory.sql` | Creates the database tables |
| `sample_data.sql` | Adds made-up sample data |

The tables are Categories, Suppliers, Warehouses, Products, Inventory, Purchase_Orders, Purchase_Order_Items, Sales_Orders, Sales_Order_Items and Inventory_Transactions.

## Requirements

- Python 3.10 or newer
- Oracle Database
- Oracle Instant Client
- An API key for an OpenAI-compatible LLM service

## Setup

1. Install the libraries:

   ```
   pip install streamlit pandas openai oracledb
   ```

2. Run `Inventory.sql` in your Oracle database. Then run `sample_data.sql` once to fill the tables.

3. In `app.py`, change the database login to yours:

   ```python
   DB_USERNAME = "hr"
   DB_PASSWORD = "hr"
   DB_DSN = "localhost:1521/orcl"
   ```

4. Set the LLM variables.

   | Variable | Meaning | Default |
   |---|---|---|
   | `AI_API_KEY` | Your API key | none |
   | `AI_BASE_URL` | API address | `https://api.longcat.chat/openai` |
   | `AI_MODEL` | Model name | `LongCat-Flash-Chat` |

   Windows Command Prompt:

   ```
   set AI_API_KEY=your_key
   ```

   Mac or Linux:

   ```
   export AI_API_KEY=your_key
   ```

   To use another provider, set `AI_BASE_URL` and `AI_MODEL` the same way. Check that the model name is available on your account.

5. Start the app:

   ```
   streamlit run app.py
   ```

## Example questions

- Show all products with their category and supplier names.
- Which products are at or below their reorder level?
- What is the total stock in each warehouse?

## Safety

- The app only runs queries that start with `SELECT` or `WITH`. This is a basic check, so connect with a read-only database user where possible. That user may need synonyms to find the tables.
- AI-written SQL can be wrong. Read it before you run it.
- Never put your API key in the code or upload it to GitHub.

## Troubleshooting

| Problem | What to check |
|---|---|
| Results show "Mock Product" | `AI_API_KEY` is not set in the terminal running the app |
| Oracle client error at startup | Instant Client is installed and on your system path |
| Table or view does not exist | `Inventory.sql` was run, and your user can access the tables |
| AI translation failed | Your key, base URL and model name |
