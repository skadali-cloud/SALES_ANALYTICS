with raw_orders as (

    select * from {{ source('raw', 'RAW_ORDERS') }}

),

wrk_orders as (

    -- replaces: temp table WRK_ORDERS + DELETE WHERE STATUS = 'CANCELLED'
    select *
    from raw_orders
    where status <> 'CANCELLED'

)

select
    order_id,
    customer_id,
    product_id,
    order_date,
    quantity,
    unit_price,
    quantity * unit_price as order_amount
from wrk_orders
