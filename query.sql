-- Reproducible SQLite aggregation for Amazon US Best Sellers Price Volatility & Category Churn (2026-11-07 to 2026-12-06)
WITH latest_daily AS (
  SELECT category_id, observed_date, MAX(id) AS snapshot_id
  FROM bs_snapshots
  WHERE status = 'complete'
    AND observed_date BETWEEN '2026-11-07' AND '2026-12-06'
  GROUP BY category_id, observed_date
), qualified_lists AS (
  SELECT c.id AS category_id, c.department, c.node, c.name,
         COUNT(DISTINCT d.observed_date) AS complete_days
  FROM bs_categories c
  JOIN latest_daily d ON d.category_id = c.id
  WHERE c.enabled = 1 AND c.marketplace = 'www.amazon.com'
  GROUP BY c.id
  HAVING complete_days >= 25
), priced_asins AS (
  SELECT q.department, q.category_id, e.asin,
         COUNT(DISTINCT d.observed_date) AS obs_days,
         MIN(e.price) AS min_price,
         MAX(e.price) AS max_price
  FROM qualified_lists q
  JOIN latest_daily d ON d.category_id = q.category_id
  JOIN bs_entries e ON e.snapshot_id = d.snapshot_id
  WHERE e.price IS NOT NULL AND e.price > 0
  GROUP BY q.department, q.category_id, e.asin
  HAVING obs_days >= 10
)
SELECT department,
       COUNT(*) AS priced_asins,
       ROUND(100.0 * AVG(CASE WHEN (max_price - min_price) / min_price >= 0.10 THEN 1.0 ELSE 0.0 END), 1)
         AS pct_with_10pct_price_swing
FROM priced_asins
GROUP BY department
ORDER BY pct_with_10pct_price_swing DESC;
