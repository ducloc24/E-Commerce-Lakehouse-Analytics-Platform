
  
    

    create table "iceberg"."mart_fact"."fact_sales__dbt_tmp"
      
      
    as (
      

select
    oi.order_item_id,
    o.order_id,
    o.order_date,
    o.customer_id,
    oi.product_id,
    oi.quantity,
    oi.price_at_purchase,
    oi.quantity * oi.price_at_purchase as revenue
from "iceberg"."mart_stg"."stg_order_items" oi
join "iceberg"."mart_stg"."stg_orders" o
    on oi.order_id = o.order_id
    );

  