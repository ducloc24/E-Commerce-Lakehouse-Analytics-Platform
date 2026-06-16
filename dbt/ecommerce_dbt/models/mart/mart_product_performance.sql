{{ config(materialized='table', schema='mart') }}

select
    p.product_id,
    p.product_name,
    p.category,
    sum(f.quantity) as total_quantity,
    sum(f.revenue) as total_revenue
from {{ ref('fact_sales') }} f
join {{ ref('dim_product') }} p
    on f.product_id = p.product_id
group by
    p.product_id,
    p.product_name,
    p.category