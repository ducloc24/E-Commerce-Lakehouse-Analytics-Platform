
  
    

    create table "iceberg"."mart_stg"."stg_customers__dbt_tmp"
      
      
    as (
      

select
    customer_id,
    first_name,
    last_name,
    address,
    email,
    phone_number
from iceberg.raw.customers
    );

  