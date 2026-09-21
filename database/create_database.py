import sqlite3

import pandas as pd  # pyright: ignore[reportMissingModuleSource]


# Load processed purchase data.
df = pd.read_csv(
    "../data/processed/ecommerce_purchases.csv",
    parse_dates=["invoicedate"],
)

df2 = pd.read_csv(
    "../data/processed/customer_rfm.csv",
)

# Connect to SQLite database.
connection = sqlite3.connect("ecommerce.db")


    # Write data to SQLite.
df.to_sql(
    "transactions",
    connection,
    if_exists="replace",
    index=False,
)

try:
    df2.to_sql(
        "rfm",
        connection,
        if_exists="replace",
        index=False
    )
finally:
    connection.close()


print("Database created successfully.")
print(f"Rows inserted: {len(df):,}")
print(f"Rows inserted: {len(df2):,}")