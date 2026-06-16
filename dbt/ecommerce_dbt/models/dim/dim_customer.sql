{{ config(materialized='table', schema='dim') }}

select
    customer_id,
    concat(first_name, ' ', last_name) as full_name,
    first_name,
    last_name,
    address,
    email,
    phone_number
from {{ ref('stg_customers') }}