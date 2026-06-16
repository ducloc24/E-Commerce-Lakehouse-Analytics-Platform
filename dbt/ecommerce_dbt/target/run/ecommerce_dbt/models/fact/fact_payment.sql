
  
    

    create table "iceberg"."mart_fact"."fact_payment__dbt_tmp"
      
      
    as (
      

select
    payment_id,
    order_id,
    payment_method,
    amount,
    transaction_status
from "iceberg"."mart_stg"."stg_payments"
    );

  