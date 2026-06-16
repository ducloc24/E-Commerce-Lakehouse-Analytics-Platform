
  
    

    create table "iceberg"."mart_stg"."stg_products__dbt_tmp"
      
      
    as (
      

select
    product_id,
    product_name,
    category,
    price,
    supplier_id
from iceberg.raw.products
    );

  