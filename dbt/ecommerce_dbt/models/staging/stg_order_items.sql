{{ config(
    materialized='table',
    schema='stg'
) }}

select
    order_item_id,
    order_id,
    product_id,
    quantity,
    price_at_purchase
from iceberg.raw.order_items