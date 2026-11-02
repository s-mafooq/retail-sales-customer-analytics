-- Monthly combined recorded line value
-- Excludes exact duplicate occurrences and selected non-merchandise stock codes.
-- Retains negative quantities and cancellation transactions.
-- This is not audited net revenue.

SELECT
    DATE_TRUNC('month', InvoiceDate) AS sales_month,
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
GROUP BY 1
ORDER BY 1;
