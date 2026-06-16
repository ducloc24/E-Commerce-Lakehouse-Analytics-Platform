{{ config(
    materialized='table',
    schema='stg'
) }}
select 
    order_id,
    order_date,
    customer_id,
    total_price
from iceberg.raw.orders