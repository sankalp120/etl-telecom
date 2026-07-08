-- staging/stg_status.sql
-- Grain: 1 row per customer
-- Purpose: rename columns to snake_case

drop table if exists staging.stg_status;
create table staging.stg_status as
select
    "Customer ID"        as customer_id,
    "Quarter"            as quarter,
    "Satisfaction Score" as satisfaction_score,
    "Customer Status"    as customer_status,
    "Churn Label"        as churn_label,
    "Churn Value"        as churn_value,
    "Churn Score"        as churn_score,
    "CLTV"               as cltv,
    "Churn Category"     as churn_category,
    "Churn Reason"       as churn_reason
from raw.status;
