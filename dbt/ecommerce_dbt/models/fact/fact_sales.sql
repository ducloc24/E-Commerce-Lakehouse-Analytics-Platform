{{ config(materialized='table', schema='fact') }}

select
    oi.order_item_id,
    o.order_id,
    o.order_date,
    o.customer_id,
    oi.product_id,
    oi.quantity,
    oi.price_at_purchase,
    oi.quantity * oi.price_at_purchase as revenue
from {{ ref('stg_order_items') }} oi
join {{ ref('stg_orders') }} o
    on oi.order_id = o.order_id