-- BigQuery Standard SQL | Original view definition, identifiers anonymized

CREATE OR REPLACE VIEW
`YOUR_PROJECT.YOUR_DATASET.dash_store_statistics` AS

WITH store_stats AS (
SELECT
service_industry_code,
ANY_VALUE(service_industry_name) AS service_industry_name,

COUNT(*) AS observation_count,

AVG(sales_per_store) AS mean_sales_per_store,

APPROX_QUANTILES(
sales_per_store, 100
)[OFFSET(50)] AS median_sales_per_store,

STDDEV_SAMP(sales_per_store) AS stddev_sales_per_store

FROM `YOUR_PROJECT.YOUR_DATASET.dash_store_efficiency`

WHERE sales_per_store IS NOT NULL

GROUP BY service_industry_code
)

SELECT
*,
SAFE_DIVIDE(
stddev_sales_per_store,
mean_sales_per_store
) * 100 AS coefficient_of_variation_pct

FROM store_stats;
