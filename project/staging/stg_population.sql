-- staging/stg_population.sql
-- Grain: 1 row per zip code
-- Purpose: rename columns to snake_case

drop table if exists staging.stg_population;
create table staging.stg_population as
select
    "Zip Code"    as zip_code,
    "Population"  as population
from raw.population;
