
-- Rank products by combined recorded line value.
-- Use the most frequently recorded description for each stock code.
-- Keep negative quantities so cancellation-coded lines offset positive lines.
-- Exclude exact duplicate occurrences and postage/manual codes.
-- This is not audited net revenue or profit.

WITH product_totals AS (
    SELECT
        StockCode,
        SUM(Quantity) AS net_recorded_units,
        COUNT(*) AS line_item_rows,
        ROUND(SUM(Quantity * UnitPrice), 2)
            AS combined_recorded_line_value
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
    GROUP BY StockCode
),
description_counts AS (
    SELECT
        StockCode,
        TRIM(Description) AS product_description,
        COUNT(*) AS description_frequency
    FROM read_parquet(
        'data/processed/online_retail_flagged.parquet'
    )
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
      AND Description IS NOT NULL
      AND TRIM(Description) <> ''
    GROUP BY StockCode, TRIM(Description)
),
ranked_descriptions AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY StockCode
            ORDER BY description_frequency DESC, product_description
        ) AS description_rank
    FROM description_counts
)
SELECT
    p.StockCode,
    d.product_description,
    d.description_frequency,
    p.net_recorded_units,
    p.line_item_rows,
    p.combined_recorded_line_value
FROM product_totals p
LEFT JOIN ranked_descriptions d
    ON p.StockCode = d.StockCode
   AND d.description_rank = 1
ORDER BY p.combined_recorded_line_value DESC
LIMIT 20;
