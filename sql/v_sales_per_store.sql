-- BigQuery Standard SQL | Original view definition, identifiers anonymized

-- Q6-1. 분기·상권·업종별 점포당 매출

CREATE OR REPLACE VIEW
`YOUR_PROJECT.YOUR_DATASET.v_sales_per_store` AS

WITH quarterly_industry_revenue AS (
SELECT
year_quarter_code,
commercial_area_code,
service_industry_code,

ANY_VALUE(commercial_area_name) AS commercial_area_name,
ANY_VALUE(service_industry_name) AS service_industry_name,

SUM(current_month_sales_amount) AS total_sales_amount

FROM `YOUR_PROJECT.YOUR_DATASET.v_sales_all`

WHERE current_month_sales_amount IS NOT NULL

GROUP BY
year_quarter_code,
commercial_area_code,
service_industry_code
),

quarterly_store_summary AS (
SELECT
year_quarter_code,
commercial_area_code,
service_industry_code,

MAX(store_count) AS total_store_count

FROM `YOUR_PROJECT.YOUR_DATASET.v_stores_all`

GROUP BY
year_quarter_code,
commercial_area_code,
service_industry_code
)

SELECT
s.year_quarter_code,
s.commercial_area_code,
s.commercial_area_name,
s.service_industry_code,
s.service_industry_name,

s.total_sales_amount,
t.total_store_count,

SAFE_DIVIDE(
s.total_sales_amount,
t.total_store_count
) AS sales_per_store

FROM quarterly_industry_revenue AS s

INNER JOIN quarterly_store_summary AS t
ON s.year_quarter_code = t.year_quarter_code
AND s.commercial_area_code = t.commercial_area_code
AND s.service_industry_code = t.service_industry_code

WHERE t.total_store_count > 0;
