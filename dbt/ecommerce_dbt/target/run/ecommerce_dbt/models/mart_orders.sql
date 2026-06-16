
  
    

    create table "iceberg"."mart"."mart_orders__dbt_tmp"
      
      
    as (
      select
    order_id,
    order_date,
    customer_id,
    total_price,
    current_timestamp as processed_at
from iceberg.raw.orders
    );

  