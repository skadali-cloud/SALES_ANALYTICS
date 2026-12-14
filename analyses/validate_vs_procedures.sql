-- Compare dbt output with the original procedure tables.
-- Compile with: dbt compile --select validate_vs_procedures
-- Then run the compiled SQL from target/compiled in a Snowflake worksheet.
-- Zero rows from every query means the migration matches.

-- Procedure 1 vs stg_clean_orders
select * from SALES_ANALYTICS.SALES.TGT_CLEAN_ORDERS
minus
select * from {{ ref('stg_clean_orders') }};

-- Procedure 2 vs int_order_details
select * from SALES_ANALYTICS.SALES.TGT_ORDER_DETAILS
minus
select * from {{ ref('int_order_details') }};

-- Procedure 3 vs fct_region_summary
select * from SALES_ANALYTICS.SALES.TGT_REGION_SUMMARY
minus
select * from {{ ref('fct_region_summary') }};
