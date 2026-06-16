

select
    customer_id,
    concat(first_name, ' ', last_name) as full_name,
    first_name,
    last_name,
    address,
    email,
    phone_number
from "iceberg"."mart_stg"."stg_customers"