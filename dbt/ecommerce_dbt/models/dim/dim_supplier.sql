{{ config(materialized='table', schema='dim') }}

select
    supplier_id,
    supplier_name,
    contact_name,
    address,
    phone_number,
    email
from {{ ref('stg_suppliers') }}