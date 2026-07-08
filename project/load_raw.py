import pandas as pd
from sqlalchemy import create_engine, text

engine = create_engine("postgresql+psycopg2://postgres:postgres@localhost:5432/telecom_etl")

with engine.begin() as conn:
    conn.execute(text("CREATE SCHEMA IF NOT EXISTS raw;"))

files = {
    "demographics": "raw/Telco_customer_churn_demographics.xlsx",
    "location": "raw/Telco_customer_churn_location.xlsx",
    "population": "raw/Telco_customer_churn_population.xlsx",
    "services": "raw/Telco_customer_churn_services.xlsx",
    "status": "raw/Telco_customer_churn_status.xlsx",
}

for table_name, path in files.items():
    df = pd.read_excel(path)
    # keep columns as-is (raw layer = no cleaning, just land the data)
    df.to_sql(table_name, engine, schema="raw", if_exists="replace", index=False)
    print(f"Loaded raw.{table_name}: {df.shape[0]} rows, {df.shape[1]} cols")
