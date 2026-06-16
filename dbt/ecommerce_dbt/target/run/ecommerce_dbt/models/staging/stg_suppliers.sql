
  
    

    create table "iceberg"."mart_stg"."stg_suppliers__dbt_tmp"
      
      
    as (
      

select
    supplier_id,
    supplier_name,
    contact_name,
    address,
    phone_number,
    email
from iceberg.raw.suppliers
    );

  