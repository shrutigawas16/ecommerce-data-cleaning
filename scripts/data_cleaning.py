import pandas as pd
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_DIR / "data" / "raw"
PROCESSED_DIR = PROJECT_DIR / "data" / "processed"

PROCESSED_DIR.mkdir(parents=True, exist_ok=True)

orders = pd.read_csv(
    RAW_DIR / "olist_orders_dataset.csv"
)

print("Original rows:", len(orders))

orders = orders.drop_duplicates(
    subset=["order_id"]
)

orders["order_purchase_timestamp"] = pd.to_datetime(
    orders["order_purchase_timestamp"],
    errors="coerce"
)

orders.to_csv(
    PROCESSED_DIR / "cleaned_orders.csv",
    index=False
)

print("Cleaned rows:", len(orders))
print("Cleaning completed!")