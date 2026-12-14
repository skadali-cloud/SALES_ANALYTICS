with order_details as (

    select * from {{ ref('int_order_details') }}

),

wrk_summary as (

    -- replaces: temp table WRK_SUMMARY
    select
        region,
        category,
        sum(quantity) as total_quantity,
        sum(order_amount) as total_amount
    from order_details
    group by region, category

),

region_manager as (

    select * from {{ source('raw', 'DIM_REGION_MANAGER') }}

)

select
    w.region,
    m.manager_name,
    w.category,
    w.total_quantity,
    w.total_amount
from wrk_summary w
left join region_manager m on w.region = m.region
