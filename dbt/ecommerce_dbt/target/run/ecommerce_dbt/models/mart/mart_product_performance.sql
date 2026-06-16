
  
    

    create table "iceberg"."mart_mart"."mart_product_performance__dbt_tmp"
      
      
    as (
      

select
    p.product_id,
    p.product_name,
    p.category,
    sum(f.quantity) as total_quantity,
    sum(f.revenue) as total_revenue
from "iceberg"."mart_fact"."fact_sales" f
join "iceberg"."mart_dim"."dim_product" p
    on f.product_id = p.product_id
group by
    p.product_id,
    p.product_name,
    p.category
    );

  