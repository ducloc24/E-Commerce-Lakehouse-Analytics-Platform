
  
    

    create table "iceberg"."mart_dim"."dim_product__dbt_tmp"
      
      
    as (
      

select
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.supplier_id,
    s.supplier_name
from "iceberg"."mart_stg"."stg_products" p
left join "iceberg"."mart_stg"."stg_suppliers" s
    on p.supplier_id = s.supplier_id
    );

  