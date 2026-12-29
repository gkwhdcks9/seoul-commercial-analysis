-- 셀 4의 집계 및 결합 방식을 SQLite용으로 단순화했다.
WITH sales AS (
  SELECT quarter, area, industry, SUM(amount) AS revenue
  FROM revenue_raw WHERE amount IS NOT NULL GROUP BY quarter, area, industry
), stores AS (
  SELECT quarter, area, industry, MAX(n) AS n
  FROM stores_raw GROUP BY quarter, area, industry
)
SELECT area, 1.0 * revenue / n FROM sales JOIN stores USING (quarter, area, industry)
WHERE n > 0 ORDER BY area;
