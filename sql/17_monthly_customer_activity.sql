WITH qualifying_transactions AS (
    SELECT
        CustomerID,
        InvoiceNo,
        InvoiceDate,
        CAST(DATE_TRUNC('month', InvoiceDate) AS DATE)
            AS purchase_month
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
      AND CustomerID IS NOT NULL
      AND NOT IsCancellationCoded
      AND Quantity > 0
      AND UnitPrice > 0
),

customer_first_purchase AS (
    SELECT
        CustomerID,
        MIN(purchase_month) AS first_purchase_month
    FROM qualifying_transactions
    GROUP BY CustomerID
),

monthly_customer_activity AS (
    SELECT
        t.purchase_month,
        t.CustomerID,
        COUNT(DISTINCT t.InvoiceNo) AS distinct_invoices,
        f.first_purchase_month
    FROM qualifying_transactions t
    JOIN customer_first_purchase f
        ON t.CustomerID = f.CustomerID
    GROUP BY
        t.purchase_month,
        t.CustomerID,
        f.first_purchase_month
)

SELECT
    STRFTIME(purchase_month, '%Y-%m') AS month,
    COUNT(*) AS active_customers,

    SUM(CASE
        WHEN purchase_month = first_purchase_month
        THEN 1 ELSE 0
    END) AS new_customers,

    SUM(CASE
        WHEN purchase_month > first_purchase_month
        THEN 1 ELSE 0
    END) AS returning_customers,

    ROUND(
        100.0 * SUM(CASE
            WHEN purchase_month > first_purchase_month
            THEN 1 ELSE 0
        END) / COUNT(*),
        2
    ) AS returning_customer_share_pct,

    SUM(distinct_invoices) AS distinct_invoices

FROM monthly_customer_activity
GROUP BY purchase_month
ORDER BY purchase_month;
