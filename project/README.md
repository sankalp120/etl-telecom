# Telecom ETL Pipeline — IBM Telco Customer Churn (5-table relational dataset)

Source: IBM Cognos Analytics Telco Customer Churn sample dataset (5 relational tables:
demographics, location, population, services, status).

## Project structure

```
project/
├── raw/                          # 5 source xlsx files (+ 1 bonus flat file, unused)
│   ├── Telco_customer_churn_demographics.xlsx
│   ├── Telco_customer_churn_location.xlsx
│   ├── Telco_customer_churn_population.xlsx
│   ├── Telco_customer_churn_services.xlsx
│   └── Telco_customer_churn_status.xlsx
├── load_raw.py                   # loads the xlsx files into Postgres `raw` schema, unmodified
├── staging/                      # staging SQL: renames + type cleanup, 1:1 with raw tables
│   ├── stg_demographics.sql
│   ├── stg_location.sql
│   ├── stg_population.sql
│   ├── stg_services.sql
│   └── stg_status.sql
├── run_staging.sh                # runs all staging SQL in order
└── requirements.txt
```

## Local setup

### 1. Install Postgres (if you don't have it)

```bash
# Ubuntu/Debian
sudo apt-get install postgresql postgresql-contrib

# Mac
brew install postgresql
brew services start postgresql
```

### 2. Create the database

```bash
createdb telecom_etl
```

### 3. Install Python deps

```bash
python3 -m venv venv
source venv/bin/activate      # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### 4. Load raw data

```bash
python3 load_raw.py
```

This connects to `postgresql://postgres:postgres@localhost:5432/telecom_etl` by default —
edit the connection string at the top of `load_raw.py` if your local Postgres user/password
differ (e.g. no password, or a different user than `postgres`).

Expected output:
```
Loaded raw.demographics: 7043 rows, 9 cols
Loaded raw.location: 7043 rows, 9 cols
Loaded raw.population: 1671 rows, 3 cols
Loaded raw.services: 7043 rows, 30 cols
Loaded raw.status: 7043 rows, 11 cols
```

### 5. Build the staging layer

```bash
chmod +x run_staging.sh
./run_staging.sh
```

This creates `staging.stg_demographics`, `staging.stg_location`, `staging.stg_population`,
`staging.stg_services`, `staging.stg_status` — same grain as raw, but snake_case columns
and Yes/No text converted to proper booleans.

### 6. Verify

```bash
psql -d telecom_etl -c "\dt raw.*"
psql -d telecom_etl -c "\dt staging.*"
psql -d telecom_etl -c "select * from staging.stg_services limit 5;"
```

## Schema notes / known data quirks

- All 4 customer-grain tables (`demographics`, `location`, `services`, `status`) have
  exactly 7,043 rows — no orphans across tables.
- `population` is at **zip-code grain** (1,671 rows), not customer grain — every zip
  code referenced in `location` has a matching row in `population` (no missing joins).
- `services.internet_type` is NULL for ~1,526 customers — this is legitimate (means
  "no internet service"), not a data quality issue.
- `services.offer` is NULL for ~3,877 customers — legitimate too (no promo offer applied).
- Source column names have spaces (`"Customer ID"`) — staging renames everything to
  snake_case so downstream SQL doesn't need constant quoting.

## Pipeline stages (where we are / what's next)

1. ✅ Raw — landed as-is
2. ✅ Staging — cleaned types, renamed columns
3. ⬜ Intermediate — join `stg_location` + `stg_population`, verify derived fields like
   `total_revenue`
4. ⬜ Marts — final `dim_customer`, `dim_geography`, `dim_services`, `fct_customer`
5. ⬜ Incremental load simulation (watermark pattern)
6. ⬜ Wire to dashboard
