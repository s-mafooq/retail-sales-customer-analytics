
WITH country_sales AS (
    SELECT
        Country,
        COUNT(*) AS line_item_rows,
        COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
        COUNT(DISTINCT CustomerID) AS identifiable_customers,
        SUM(Quantity) AS net_recorded_units,
        SUM(Quantity * UnitPrice) AS combined_recorded_line_value
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
    GROUP BY Country
),
ranked AS (
    SELECT
        *,
        RANK() OVER (
            ORDER BY combined_recorded_line_value DESC
        ) AS value_rank,
        100.0 * combined_recorded_line_value
            / SUM(combined_recorded_line_value) OVER ()
            AS share_of_recorded_value_pct
    FROM country_sales
)
SELECT
    Country,
    value_rank,
    line_item_rows,
    distinct_invoices,
    identifiable_customers,
    net_recorded_units,
    ROUND(combined_recorded_line_value, 2)
        AS combined_recorded_line_value,
    ROUND(share_of_recorded_value_pct, 2)
        AS share_of_recorded_value_pct
FROM ranked
ORDER BY value_rank, Country;
