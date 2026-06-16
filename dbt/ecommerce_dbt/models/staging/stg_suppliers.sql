{{ config(
    materialized='table',
    schema='stg'
) }}

select
    supplier_id,
    supplier_name,
    contact_name,
    address,
    phone_number,
    email
from iceberg.raw.suppliers