
-- Monthly recorded gross line value
-- Includes all source rows; not reconciled net revenue.

SELECT
    DATE_TRUNC('month', InvoiceDate) AS sales_month,
    COUNT(*) AS line_item_rows,
    COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
    ROUND(SUM(Quantity * UnitPrice), 2) AS gross_line_value
FROM read_parquet(
    'data/processed/online_retail_flagged.parquet'
)
GROUP BY 1
ORDER BY 1;
