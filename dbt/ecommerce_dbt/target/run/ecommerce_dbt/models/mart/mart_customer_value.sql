
  
    

    create table "iceberg"."mart_mart"."mart_customer_value__dbt_tmp"
      
      
    as (
      

select
    c.customer_id,
    c.full_name,
    count(distinct f.order_id) as total_orders,
    sum(f.revenue) as lifetime_value
from "iceberg"."mart_fact"."fact_sales" f
join "iceberg"."mart_dim"."dim_customer" c
    on f.customer_id = c.customer_id
group by
    c.customer_id,
    c.full_name
    );

  