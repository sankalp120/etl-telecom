-- staging/stg_services.sql
-- Grain: 1 row per customer
-- Purpose: rename columns, standardize Yes/No to boolean, clean charges

drop table if exists staging.stg_services;
create table staging.stg_services as
select
    "Customer ID"                          as customer_id,
    "Quarter"                              as quarter,
    case "Referred a Friend" when 'Yes' then true when 'No' then false end as referred_a_friend,
    "Number of Referrals"                  as number_of_referrals,
    "Tenure in Months"                     as tenure_months,
    "Offer"                                as offer,                       -- null = no promo offer applied
    case "Phone Service" when 'Yes' then true when 'No' then false end     as has_phone_service,
    "Avg Monthly Long Distance Charges"    as avg_monthly_long_distance_charges,
    case "Multiple Lines" when 'Yes' then true when 'No' then false end as has_multiple_lines,
    case "Internet Service" when 'Yes' then true when 'No' then false end  as has_internet_service,
    "Internet Type"                        as internet_type,                -- null = no internet service
    "Avg Monthly GB Download"              as avg_monthly_gb_download,
    case "Online Security" when 'Yes' then true when 'No' then false end   as has_online_security,
    case "Online Backup" when 'Yes' then true when 'No' then false end     as has_online_backup,
    case "Device Protection Plan" when 'Yes' then true when 'No' then false end as has_device_protection,
    case "Premium Tech Support" when 'Yes' then true when 'No' then false end   as has_premium_tech_support,
    case "Streaming TV" when 'Yes' then true when 'No' then false end      as has_streaming_tv,
    case "Streaming Movies" when 'Yes' then true when 'No' then false end  as has_streaming_movies,
    case "Streaming Music" when 'Yes' then true when 'No' then false end   as has_streaming_music,
    case "Unlimited Data" when 'Yes' then true when 'No' then false end    as has_unlimited_data,
    "Contract"                             as contract_type,
    case "Paperless Billing" when 'Yes' then true when 'No' then false end as is_paperless_billing,
    "Payment Method"                       as payment_method,
    "Monthly Charge"                       as monthly_charge,
    "Total Charges"                        as total_charges,
    "Total Refunds"                        as total_refunds,
    "Total Extra Data Charges"             as total_extra_data_charges,
    "Total Long Distance Charges"          as total_long_distance_charges,
    "Total Revenue"                        as total_revenue
from raw.services;
