import sqlite3
import pandas as pd
from pathlib import Path

# Paths
DATA_DIR = Path("data/raw")
DB_PATH = "marketplace.db"

# Connect to SQLite (creates DB if not exists)
conn = sqlite3.connect(DB_PATH)

# Load CSVs into SQLite
tables = {
    "orders": "olist_orders_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "order_reviews": "olist_order_reviews_dataset.csv",
    "sellers": "olist_sellers_dataset.csv",
}

for table, file in tables.items():
    df = pd.read_csv(DATA_DIR / file)
    df.to_sql(table, conn, if_exists="replace", index=False)
    print(f"Loaded {table}")

print("All tables loaded successfully.")

# Run SQL files
sql_files = [
    "sql/seller_metrics.sql",
    "sql/review_metrics.sql",
    "sql/seller_risk_score.sql",
]

# Execute SQL files to create views
for sql_file in sql_files:
    with open(sql_file, "r") as f:
        conn.executescript(f.read())
    print(f"Executed {sql_file}")

# Query final output
final_query = "SELECT * FROM seller_risk_score LIMIT 10;"
result = pd.read_sql_query(final_query, conn)
print("\nFinal seller risk scores:")
print(result)


conn.close()
