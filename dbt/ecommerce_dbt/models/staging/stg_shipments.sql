{{ config(
    materialized='table',
    schema='stg'
) }}

select
    shipment_id,
    order_id,
    shipment_date,
    carrier,
    tracking_number,
    delivery_date,
    shipment_status
from iceberg.raw.shipments