
  
    

    create table "iceberg"."mart_stg"."stg_orders__dbt_tmp"
      
      
    as (
      
select 
    order_id,
    order_date,
    customer_id,
    total_price
from iceberg.raw.orders
    );

  