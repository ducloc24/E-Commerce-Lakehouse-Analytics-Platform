
  
    

    create table "iceberg"."mart_mart"."mart_sales_daily__dbt_tmp"
      
      
    as (
      

select
    order_date,
    count(distinct order_id) as total_orders,
    sum(quantity) as total_quantity,
    sum(revenue) as total_revenue
from "iceberg"."mart_fact"."fact_sales"
group by order_date
    );

  