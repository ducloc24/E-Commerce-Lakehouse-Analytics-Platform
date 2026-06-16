{{ config(materialized='table', schema='dim') }}

select
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.supplier_id,
    s.supplier_name
from {{ ref('stg_products') }} p
left join {{ ref('stg_suppliers') }} s
    on p.supplier_id = s.supplier_id