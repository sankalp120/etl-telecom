-- staging/stg_location.sql
-- Grain: 1 row per customer
-- Purpose: rename columns to snake_case, split Lat Long if needed (already have separate lat/long cols)

drop table if exists staging.stg_location;
create table staging.stg_location as
select
    "Customer ID"  as customer_id,
    "Country"      as country,
    "State"        as state,
    "City"         as city,
    "Zip Code"     as zip_code,
    "Latitude"     as latitude,
    "Longitude"    as longitude
from raw.location;
