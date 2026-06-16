
  
    

    create table "iceberg"."mart_dim"."dim_supplier__dbt_tmp"
      
      
    as (
      

select
    supplier_id,
    supplier_name,
    contact_name,
    address,
    phone_number,
    email
from "iceberg"."mart_stg"."stg_suppliers"
    );

  