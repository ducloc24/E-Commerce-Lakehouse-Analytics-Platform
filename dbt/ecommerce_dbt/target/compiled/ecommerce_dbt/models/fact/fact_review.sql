

select
    review_id,
    product_id,
    customer_id,
    rating,
    review_text,
    review_date
from "iceberg"."mart_stg"."stg_reviews"