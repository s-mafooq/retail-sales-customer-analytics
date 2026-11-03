-- Monthly invoice metrics using the reconciled dashboard filters.
-- Excludes later exact duplicate occurrences and selected non-merchandise codes.
-- Retains cancellation-coded rows and negative quantities.
-- Average recorded value per invoice uses the same filtered transaction population.

WITH invoice_metrics AS (
    SELECT
        DATE_TRUNC('month', InvoiceDate) AS sales_month,
        InvoiceNo,
        SUM(Quantity * UnitPrice) AS invoice_recorded_value
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
    GROUP BY 1, 2
)

SELECT
    sales_month,
    COUNT(*) AS distinct_invoices,
    ROUND(SUM(invoice_recorded_value), 2)
        AS combined_recorded_line_value,
    ROUND(AVG(invoice_recorded_value), 2)
        AS average_recorded_value_per_invoice
FROM invoice_metrics
GROUP BY sales_month
ORDER BY sales_month;
