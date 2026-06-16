{{ config(materialized='table', schema='fact') }}

select
    review_id,
    product_id,
    customer_id,
    rating,
    review_text,
    review_date
from {{ ref('stg_reviews') }}