WITH customer_values AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
        SUM(Quantity * UnitPrice) AS recorded_value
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

ranked_customers AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY recorded_value DESC, CustomerID
        ) AS customer_rank,
        COUNT(*) OVER () AS total_customers
    FROM customer_values
),

customer_segments AS (
    SELECT
        *,
        CASE
            WHEN customer_rank <= CEIL(total_customers * 0.10)
                THEN 'Top 10%'
            WHEN customer_rank <= CEIL(total_customers * 0.20)
                THEN 'Next 10%'
            WHEN customer_rank <= CEIL(total_customers * 0.50)
                THEN 'Next 30%'
            ELSE 'Bottom 50%'
        END AS customer_segment
    FROM ranked_customers
)

SELECT
    customer_segment,
    COUNT(*) AS customers,
    ROUND(SUM(recorded_value), 2) AS total_recorded_value,
    ROUND(
        100.0 * SUM(recorded_value)
        / SUM(SUM(recorded_value)) OVER (),
        2
    ) AS recorded_value_share_pct,
    ROUND(AVG(recorded_value), 2) AS average_value_per_customer
FROM customer_segments
GROUP BY customer_segment
ORDER BY
    CASE customer_segment
        WHEN 'Top 10%' THEN 1
        WHEN 'Next 10%' THEN 2
        WHEN 'Next 30%' THEN 3
        ELSE 4
    END;
