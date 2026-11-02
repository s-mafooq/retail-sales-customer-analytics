WITH invoice_dates AS (
    SELECT
        CustomerID,
        InvoiceNo,
        MIN(InvoiceDate) AS invoice_date
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
      AND CustomerID IS NOT NULL
      AND NOT IsCancellationCoded
      AND Quantity > 0
      AND UnitPrice > 0
    GROUP BY CustomerID, InvoiceNo
),

ranked_invoices AS (
    SELECT
        CustomerID,
        invoice_date,
        ROW_NUMBER() OVER (
            PARTITION BY CustomerID
            ORDER BY invoice_date, InvoiceNo
        ) AS purchase_number
    FROM invoice_dates
),

intervals AS (
    SELECT
        first_purchase.CustomerID,
        DATE_DIFF(
            'day',
            first_purchase.invoice_date,
            second_purchase.invoice_date
        ) AS days_to_second_purchase
    FROM ranked_invoices first_purchase
    JOIN ranked_invoices second_purchase
        ON first_purchase.CustomerID = second_purchase.CustomerID
       AND second_purchase.purchase_number = 2
    WHERE first_purchase.purchase_number = 1
),

bands AS (
    SELECT
        CASE
            WHEN days_to_second_purchase <= 7 THEN '0-7 days'
            WHEN days_to_second_purchase <= 30 THEN '8-30 days'
            WHEN days_to_second_purchase <= 60 THEN '31-60 days'
            WHEN days_to_second_purchase <= 90 THEN '61-90 days'
            WHEN days_to_second_purchase <= 180 THEN '91-180 days'
            ELSE 'More than 180 days'
        END AS return_band,

        CASE
            WHEN days_to_second_purchase <= 7 THEN 1
            WHEN days_to_second_purchase <= 30 THEN 2
            WHEN days_to_second_purchase <= 60 THEN 3
            WHEN days_to_second_purchase <= 90 THEN 4
            WHEN days_to_second_purchase <= 180 THEN 5
            ELSE 6
        END AS sort_order
    FROM intervals
)

SELECT
    return_band,
    COUNT(*) AS customers,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_share_pct
FROM bands
GROUP BY return_band, sort_order
ORDER BY sort_order;
