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
        InvoiceNo,
        invoice_date,
        ROW_NUMBER() OVER (
            PARTITION BY CustomerID
            ORDER BY invoice_date, InvoiceNo
        ) AS purchase_number
    FROM invoice_dates
),

purchase_intervals AS (
    SELECT
        first_purchase.CustomerID,
        first_purchase.invoice_date AS first_purchase_date,
        second_purchase.invoice_date AS second_purchase_date,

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
)

SELECT
    COUNT(*) AS customers_with_second_purchase,

    ROUND(AVG(days_to_second_purchase), 2)
        AS average_days_to_second_purchase,

    MEDIAN(days_to_second_purchase)
        AS median_days_to_second_purchase,

    SUM(CASE WHEN days_to_second_purchase <= 7
        THEN 1 ELSE 0 END) AS returned_within_7_days,

    SUM(CASE WHEN days_to_second_purchase <= 30
        THEN 1 ELSE 0 END) AS returned_within_30_days,

    SUM(CASE WHEN days_to_second_purchase <= 60
        THEN 1 ELSE 0 END) AS returned_within_60_days,

    SUM(CASE WHEN days_to_second_purchase <= 90
        THEN 1 ELSE 0 END) AS returned_within_90_days

FROM purchase_intervals;
