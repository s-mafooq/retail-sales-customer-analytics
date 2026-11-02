-- Distribution of identifiable customers by qualifying invoice count.

WITH customer_purchases AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS distinct_invoices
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
),
frequency_groups AS (
    SELECT
        CASE
            WHEN distinct_invoices = 1 THEN '1 invoice'
            WHEN distinct_invoices BETWEEN 2 AND 3 THEN '2-3 invoices'
            WHEN distinct_invoices BETWEEN 4 AND 5 THEN '4-5 invoices'
            WHEN distinct_invoices BETWEEN 6 AND 10 THEN '6-10 invoices'
            ELSE '11+ invoices'
        END AS frequency_band,
        CASE
            WHEN distinct_invoices = 1 THEN 1
            WHEN distinct_invoices BETWEEN 2 AND 3 THEN 2
            WHEN distinct_invoices BETWEEN 4 AND 5 THEN 3
            WHEN distinct_invoices BETWEEN 6 AND 10 THEN 4
            ELSE 5
        END AS sort_order
    FROM customer_purchases
)
SELECT
    frequency_band,
    COUNT(*) AS customers,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_share_pct
FROM frequency_groups
GROUP BY frequency_band, sort_order
ORDER BY sort_order;