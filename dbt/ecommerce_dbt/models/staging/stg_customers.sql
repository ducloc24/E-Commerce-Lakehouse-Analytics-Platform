{{ config(
    materialized='table',
    schema='stg'
) }}

select
    customer_id,
    first_name,
    last_name,
    address,
    email,
    phone_number
from iceberg.raw.customers