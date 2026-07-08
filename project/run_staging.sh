#!/bin/bash
# Runs all staging SQL scripts against the telecom_etl database, in order.
# Usage: ./run_staging.sh
set -e

DB_NAME="telecom_etl"

for f in staging/stg_demographics.sql staging/stg_location.sql staging/stg_population.sql staging/stg_services.sql staging/stg_status.sql; do
  echo "=== Running $f ==="
  psql -d "$DB_NAME" -f "$f"
done

echo "All staging tables built."
