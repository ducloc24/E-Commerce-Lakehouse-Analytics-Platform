{{ config(materialized='table', schema='mart') }}

select
    order_date,
    count(distinct order_id) as total_orders,
    sum(quantity) as total_quantity,
    sum(revenue) as total_revenue
from {{ ref('fact_sales') }}
group by order_date