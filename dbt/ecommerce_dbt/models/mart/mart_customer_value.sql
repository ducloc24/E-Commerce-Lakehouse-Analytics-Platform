{{ config(materialized='table', schema='mart') }}

select
    c.customer_id,
    c.full_name,
    count(distinct f.order_id) as total_orders,
    sum(f.revenue) as lifetime_value
from {{ ref('fact_sales') }} f
join {{ ref('dim_customer') }} c
    on f.customer_id = c.customer_id
group by
    c.customer_id,
    c.full_name