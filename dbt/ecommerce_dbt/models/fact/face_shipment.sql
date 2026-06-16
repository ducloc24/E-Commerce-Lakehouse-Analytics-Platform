{{ config(materialized='table', schema='fact') }}

select
    shipment_id,
    order_id,
    shipment_date,
    carrier,
    tracking_number,
    delivery_date,
    shipment_status,
    date_diff('day', shipment_date, delivery_date) as delivery_days
from {{ ref('stg_shipments') }}