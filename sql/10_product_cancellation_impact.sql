
-- Compare positive merchandise value and cancellation-coded value by product.
-- Diagnostic summary; not audited net revenue.

SELECT
    StockCode,
    MAX(Description) AS product_description,
    ROUND(
        SUM(
            CASE
                WHEN Quantity > 0
                 AND UnitPrice > 0
                 AND NOT IsExactDuplicate
                 AND NOT IsCancellationCoded
                THEN Quantity * UnitPrice
                ELSE 0
            END
        ),
        2
    ) AS positive_merchandise_value,
    ROUND(
        SUM(
            CASE
                WHEN IsCancellationCoded
                THEN Quantity * UnitPrice
                ELSE 0
            END
        ),
        2
    ) AS cancellation_coded_value,
    ROUND(SUM(Quantity * UnitPrice), 2) AS all_recorded_line_value
FROM read_parquet(
    'data/processed/online_retail_flagged.parquet'
)
WHERE StockCode = '23843'
GROUP BY StockCode;
