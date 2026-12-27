import pandas as pd
import sqlite3
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parents[1]

DATA_DIR = PROJECT_DIR / "data" / "processed"

conn = sqlite3.connect(
    DATA_DIR / "ecommerce.db"
)

orders = pd.read_csv(
    DATA_DIR / "cleaned_orders.csv"
)

orders.to_sql(
    "orders",
    conn,
    if_exists="replace",
    index=False
)

print("Orders table loaded successfully!")

conn.close()