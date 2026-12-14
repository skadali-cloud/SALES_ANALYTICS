with orders as (

    select * from {{ ref('stg_clean_orders') }}

),

customers as (

    select * from {{ source('raw', 'DIM_CUSTOMER') }}

),

products as (

    select * from {{ source('raw', 'DIM_PRODUCT') }}

)

select
    o.order_id,
    o.order_date,
    c.customer_name,
    c.region,
    p.product_name,
    p.category,
    o.quantity,
    o.order_amount
from orders o
join customers c on o.customer_id = c.customer_id
join products p on o.product_id = p.product_id
