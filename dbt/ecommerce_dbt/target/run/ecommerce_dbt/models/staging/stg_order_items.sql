
  
    

    create table "iceberg"."mart_stg"."stg_order_items__dbt_tmp"
      
      
    as (
      

select
    order_item_id,
    order_id,
    product_id,
    quantity,
    price_at_purchase
from iceberg.raw.order_items
    );

  