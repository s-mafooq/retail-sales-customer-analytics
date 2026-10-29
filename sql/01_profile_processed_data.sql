-- Retail Sales Analytics
-- First SQL profile of the prepared dataset

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
    COUNT(DISTINCT CustomerID) AS identifiable_customers,
    SUM(CASE WHEN IsExactDuplicate THEN 1 ELSE 0 END)
        AS exact_duplicate_occurrences,
    SUM(CASE WHEN HasMissingCustomerID THEN 1 ELSE 0 END)
        AS rows_missing_customer_id,
    SUM(CASE WHEN IsCancellationCoded THEN 1 ELSE 0 END)
        AS cancellation_coded_rows,
    SUM(CASE WHEN HasNegativeQuantity THEN 1 ELSE 0 END)
        AS negative_quantity_rows
FROM read_parquet(
    'data/processed/online_retail_flagged.parquet'
);
