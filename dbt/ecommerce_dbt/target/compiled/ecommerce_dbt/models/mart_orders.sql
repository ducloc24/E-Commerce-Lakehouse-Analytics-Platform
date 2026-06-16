select
    order_id,
    order_date,
    customer_id,
    total_price,
    current_timestamp as processed_at
from iceberg.raw.orders