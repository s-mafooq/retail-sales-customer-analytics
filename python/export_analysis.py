
from pathlib import Path
import duckdb

ROOT = Path(__file__).resolve().parent.parent
DATA_FILE = ROOT / "data" / "processed" / "online_retail_flagged.parquet"
OUTPUT_DIR = ROOT / "data" / "processed" / "analysis_exports"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

monthly_sql = """
SELECT
    STRFTIME(InvoiceDate, '%Y-%m') AS sales_month,
    COUNT(*) AS line_item_rows,
    COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
    COUNT(DISTINCT CustomerID) AS identifiable_customers,
    SUM(Quantity) AS net_recorded_units,
    ROUND(SUM(Quantity * UnitPrice), 2)
        AS combined_recorded_line_value
FROM read_parquet(?)
WHERE NOT IsExactDuplicate
  AND StockCode NOT IN ('DOT', 'POST', 'M')
GROUP BY sales_month
ORDER BY sales_month
"""

country_sql = """
WITH country_sales AS (
    SELECT
        Country,
        COUNT(*) AS line_item_rows,
        COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
        COUNT(DISTINCT CustomerID) AS identifiable_customers,
        SUM(Quantity) AS net_recorded_units,
        SUM(Quantity * UnitPrice) AS combined_recorded_line_value
    FROM read_parquet(?)
    WHERE NOT IsExactDuplicate
      AND StockCode NOT IN ('DOT', 'POST', 'M')
    GROUP BY Country
)
SELECT
    *,
    RANK() OVER (
        ORDER BY combined_recorded_line_value DESC
    ) AS value_rank,
    ROUND(
        100.0 * combined_recorded_line_value
        / SUM(combined_recorded_line_value) OVER (),
        2
    ) AS share_of_recorded_value_pct
FROM country_sales
ORDER BY value_rank, Country
"""

with duckdb.connect() as con:
    monthly = con.execute(monthly_sql, [str(DATA_FILE)]).fetchdf()
    countries = con.execute(country_sql, [str(DATA_FILE)]).fetchdf()

monthly_path = OUTPUT_DIR / "monthly_sales_summary.csv"
country_path = OUTPUT_DIR / "country_sales_summary.csv"

monthly.to_csv(monthly_path, index=False)
countries.to_csv(country_path, index=False)

print(f"Monthly summary: {monthly_path}")
print(f"Country summary: {country_path}")
print(f"Monthly rows exported: {len(monthly)}")
print(f"Country rows exported: {len(countries)}")
