
-- Top merchandise products by provisional recorded value.
-- Excludes known postage and manual-entry codes.
-- Does not claim audited net revenue or profit.

SELECT
    StockCode,
    MAX(Description) AS product_description,
    SUM(Quantity) AS units_recorded,
    COUNT(*) AS line_item_rows,
    ROUND(SUM(Quantity * UnitPrice), 2) AS recorded_merchandise_value
FROM read_parquet(
    'data/processed/online_retail_flagged.parquet'
)
WHERE Quantity > 0
  AND UnitPrice > 0
  AND NOT IsCancellationCoded
  AND NOT IsExactDuplicate
  AND StockCode NOT IN ('DOT', 'POST', 'M')
GROUP BY StockCode
ORDER BY recorded_merchandise_value DESC
LIMIT 20;
