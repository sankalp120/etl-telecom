-- staging/stg_demographics.sql
-- Grain: 1 row per customer
-- Purpose: rename columns to snake_case, standardize Yes/No to boolean

drop table if exists staging.stg_demographics;
create table staging.stg_demographics as
select
    "Customer ID"                       as customer_id,
    "Gender"                            as gender,
    "Age"                               as age,
    case "Under 30" when 'Yes' then true when 'No' then false end   as is_under_30,
    case "Senior Citizen" when 'Yes' then true when 'No' then false end as is_senior_citizen,
    case "Married" when 'Yes' then true when 'No' then false end    as is_married,
    case "Dependents" when 'Yes' then true when 'No' then false end as has_dependents,
    "Number of Dependents"              as number_of_dependents
from raw.demographics;
