
-- Compare recorded line value with a provisional merchandise measure.
-- The second measure is not audited net revenue.

SELECT
    'All recorded rows' AS metric,
    COUNT(*) AS line_item_rows,
    ROUND(SUM(Quantity * UnitPrice), 2) AS value_amount
FROM read_parquet('data/processed/online_retail_flagged.parquet')

UNION ALL

SELECT
    'Positive quantity and positive price; exclude C invoices and duplicate occurrences',
    COUNT(*),
    ROUND(SUM(Quantity * UnitPrice), 2)
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE Quantity > 0
  AND UnitPrice > 0
  AND NOT IsCancellationCoded
  AND NOT IsExactDuplicate;
