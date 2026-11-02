WITH monthly_customer_activity AS (
    SELECT DISTINCT
        CustomerID,
        CAST(DATE_TRUNC('month', InvoiceDate) AS DATE)
            AS activity_month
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

customer_cohorts AS (
    SELECT
        CustomerID,
        MIN(activity_month) AS cohort_month
    FROM monthly_customer_activity
    GROUP BY CustomerID
),

cohort_activity AS (
    SELECT
        a.CustomerID,
        c.cohort_month,
        a.activity_month,

        DATE_DIFF(
            'month',
            c.cohort_month,
            a.activity_month
        ) + 1 AS cohort_age_month

    FROM monthly_customer_activity a
    JOIN customer_cohorts c
        ON a.CustomerID = c.CustomerID
),

cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(*) AS cohort_size
    FROM customer_cohorts
    GROUP BY cohort_month
),

retention AS (
    SELECT
        a.cohort_month,
        a.cohort_age_month,
        s.cohort_size,
        COUNT(DISTINCT a.CustomerID) AS active_customers
    FROM cohort_activity a
    JOIN cohort_sizes s
        ON a.cohort_month = s.cohort_month
    GROUP BY
        a.cohort_month,
        a.cohort_age_month,
        s.cohort_size
)

SELECT
    STRFTIME(cohort_month, '%Y-%m') AS cohort,
    cohort_age_month,
    cohort_size,
    active_customers,

    ROUND(
        100.0 * active_customers / cohort_size,
        2
    ) AS retention_pct

FROM retention
ORDER BY cohort_month, cohort_age_month;
