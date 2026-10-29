
-- Transaction classification summary.
-- These labels are diagnostic signals, not accounting conclusions.

SELECT
    CASE
        WHEN IsCancellationCoded THEN 'C-prefixed invoice'
        WHEN HasNegativeQuantity THEN 'Negative quantity without C prefix'
        WHEN HasNegativeUnitPrice THEN 'Negative unit price'
        WHEN HasZeroUnitPrice THEN 'Zero unit price'
        ELSE 'Other rows'
    END AS transaction_group,
    COUNT(*) AS line_item_rows,
    COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
    ROUND(SUM(Quantity * UnitPrice), 2) AS recorded_line_value
FROM read_parquet(
    'data/processed/online_retail_flagged.parquet'
)
GROUP BY 1
ORDER BY line_item_rows DESC;
