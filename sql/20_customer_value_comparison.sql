WITH customer_purchases AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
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
),

customer_groups AS (
    SELECT
        CASE
            WHEN distinct_invoices = 1 THEN 'One-time purchaser'
            ELSE 'Repeat purchaser'
        END AS purchase_group,
        distinct_invoices,
        combined_recorded_line_value
    FROM customer_purchases
)

SELECT
    purchase_group,

    COUNT(*) AS customers,

    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_share_pct,

    ROUND(
        SUM(combined_recorded_line_value),
        2
    ) AS total_recorded_value,

    ROUND(
        AVG(combined_recorded_line_value),
        2
    ) AS average_recorded_value_per_customer,

    ROUND(
        MEDIAN(combined_recorded_line_value),
        2
    ) AS median_recorded_value_per_customer,

    ROUND(
        AVG(distinct_invoices),
        2
    ) AS average_invoices_per_customer,

    MEDIAN(distinct_invoices)
        AS median_invoices_per_customer

FROM customer_groups
GROUP BY purchase_group
ORDER BY
    CASE
        WHEN purchase_group = 'One-time purchaser' THEN 1
        ELSE 2
    END;
