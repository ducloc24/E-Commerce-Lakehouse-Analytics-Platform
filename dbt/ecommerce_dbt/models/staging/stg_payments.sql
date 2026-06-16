{{ config(
    materialized='table',
    schema='stg'
) }}

select
    payment_id,
    order_id,
    payment_method,
    amount,
    transaction_status
from iceberg.raw.payments