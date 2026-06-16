{{ config(
    materialized='table',
    schema='stg'
) }}

select
    review_id,
    product_id,
    customer_id,
    rating,
    review_text,
    review_date
from iceberg.raw.reviews