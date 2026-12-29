-- 셀 3 · 상권과 분기 단위로 매출액과 거래 건수를 합산합니다.
CREATE OR REPLACE VIEW
  `YOUR_PROJECT.YOUR_DATASET.dash_area_quarter` AS

SELECT
  year_quarter_code,
  commercial_area_code,
  ANY_VALUE(commercial_area_name) AS commercial_area_name,

  SUM(current_month_sales_amount) AS total_sales,
  SUM(current_month_sales_transaction_count) AS total_transactions,

  COUNTIF(current_month_sales_amount IS NOT NULL) AS valid_sales_rows

FROM `YOUR_PROJECT.YOUR_DATASET.v_sales_all`

GROUP BY
  year_quarter_code,
  commercial_area_code;
