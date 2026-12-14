# sales_analytics dbt project

dbt version of the three chained Snowflake procedures:

| Procedure | dbt model | Layer |
| --- | --- | --- |
| SP_LOAD_CLEAN_ORDERS | stg_clean_orders | staging |
| SP_LOAD_ORDER_DETAILS | int_order_details | intermediate |
| SP_LOAD_REGION_SUMMARY | fct_region_summary | marts |

All models build into SALES_ANALYTICS.SALES. Source tables must already exist there
(run the scripts in ../../Snowflake/SALES_ANALYTICS/Tables first).

## Run locally (Windows PowerShell)

```powershell
cd <path>\DBT_POC\DBT\SALES_ANALYTICS
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt

$env:SNOWFLAKE_PASSWORD = "your-password"

dbt debug
dbt build
```

Before `dbt debug`, edit `role` and `warehouse` in profiles.yml.

## Check the result

```sql
SELECT * FROM SALES_ANALYTICS.SALES.FCT_REGION_SUMMARY ORDER BY REGION, CATEGORY;
```

Expected: 4 rows (NORTH COMPUTERS, NORTH DISPLAY, SOUTH ACCESSORIES, WEST ACCESSORIES).
