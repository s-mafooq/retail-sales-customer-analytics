
-- Country-level sales analysis.
-- Exclude exact duplicate occurrences and known postage/manual codes.
-- Retain negative quantities so recorded cancellations offset sales.
-- This is combined recorded line value, not audited net revenue or profit.

SELECT
    Country,
    COUNT(*) AS line_item_rows,
    COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
    COUNT(DISTINCT CustomerID) AS identifiable_customers,
    SUM(Quantity) AS net_recorded_units,
    ROUND(SUM(Quantity * UnitPrice), 2)
        AS combined_recorded_line_value
FROM read_parquet(
    'data/processed/online_retail_flagged.parquet'
)
WHERE NOT IsExactDuplicate
  AND StockCode NOT IN ('DOT', 'POST', 'M')
GROUP BY Country
ORDER BY combined_recorded_line_value DESC;
