WITH base AS (
    SELECT
        CustomerID,
        Country,
        InvoiceNo,
        IsCancellationCoded,
        Quantity,
        UnitPrice
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
      AND CustomerID IS NOT NULL
),

customer_summary AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT Country) AS country_count,
        COUNT(DISTINCT InvoiceNo) AS all_invoices,

        COUNT(DISTINCT CASE
            WHEN NOT IsCancellationCoded
             AND Quantity > 0
             AND UnitPrice > 0
            THEN InvoiceNo
        END) AS qualifying_invoices

    FROM base
    GROUP BY CustomerID
)

SELECT
    COUNT(*) AS global_identifiable_customers,

    SUM(CASE
        WHEN qualifying_invoices > 0 THEN 1
        ELSE 0
    END) AS qualifying_customers,

    SUM(CASE
        WHEN qualifying_invoices = 0 THEN 1
        ELSE 0
    END) AS customers_without_qualifying_purchases,

    SUM(CASE
        WHEN country_count > 1 THEN 1
        ELSE 0
    END) AS customers_in_multiple_countries,

    SUM(CASE
        WHEN qualifying_invoices > 0
         AND qualifying_invoices < all_invoices
        THEN 1
        ELSE 0
    END) AS customers_with_mixed_transaction_types

FROM customer_summary;
