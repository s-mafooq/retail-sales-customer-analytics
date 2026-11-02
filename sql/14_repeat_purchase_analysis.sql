
-- Repeat-purchase analysis at customer level.
-- Uses distinct invoices, not product line-item counts.
-- Excludes exact duplicate occurrences and known postage/manual codes.
-- Customers with missing IDs cannot be classified.

WITH customer_purchases AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
        COUNT(DISTINCT CAST(InvoiceDate AS DATE)) AS purchase_days,
        MIN(InvoiceDate) AS first_purchase,
        MAX(InvoiceDate) AS last_purchase,
        ROUND(SUM(Quantity * UnitPrice), 2)
            AS combined_recorded_line_value
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
      AND CustomerID IS NOT NULL
      AND NOT IsCancellationCoded
      AND Quantity > 0
      AND UnitPrice > 0
    GROUP BY CustomerID
)
SELECT
    CASE
        WHEN distinct_invoices = 1 THEN 'One invoice'
        ELSE 'Repeat purchaser'
    END AS purchase_group,
    COUNT(*) AS customers,
    ROUND(AVG(distinct_invoices), 2) AS avg_invoices_per_customer,
    ROUND(AVG(combined_recorded_line_value), 2)
        AS avg_recorded_value_per_customer
FROM customer_purchases
GROUP BY purchase_group
ORDER BY customers DESC;
