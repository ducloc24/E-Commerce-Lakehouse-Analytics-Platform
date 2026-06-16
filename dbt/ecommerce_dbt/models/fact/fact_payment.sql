{{ config(materialized='table', schema='fact') }}

select
    payment_id,
    order_id,
    payment_method,
    amount,
    transaction_status
from {{ ref('stg_payments') }}