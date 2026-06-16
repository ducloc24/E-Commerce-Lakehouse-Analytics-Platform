{{ config(
    materialized='table',
    schema='stg'
) }}

select
    product_id,
    product_name,
    category,
    price,
    supplier_id
from iceberg.raw.products