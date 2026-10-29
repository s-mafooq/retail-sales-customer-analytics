
-- Monthly invoice volume and recorded value per invoice.
-- Values are descriptive and not reconciled net revenue.

WITH invoice_metrics AS (
    SELECT
        DATE_TRUNC('month', InvoiceDate) AS sales_month,
        InvoiceNo,
        SUM(Quantity * UnitPrice) AS invoice_line_value
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    GROUP BY 1, 2
)
SELECT
    sales_month,
    COUNT(*) AS invoice_count,
    ROUND(SUM(invoice_line_value), 2) AS gross_line_value,
    ROUND(AVG(invoice_line_value), 2) AS average_recorded_value_per_invoice
FROM invoice_metrics
GROUP BY 1
ORDER BY 1;
