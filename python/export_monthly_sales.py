from pathlib import Path
import duckdb

ROOT = Path(__file__).resolve().parent.parent
DATA_FILE = ROOT / "data" / "processed" / "online_retail_flagged.parquet"
OUTPUT_DIR = ROOT / "data" / "processed" / "analysis_exports"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

sql = """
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

with duckdb.connect() as con:
    monthly = con.execute(sql, [str(DATA_FILE)]).fetchdf()

output = OUTPUT_DIR / "monthly_sales_summary.csv"
monthly.to_csv(output, index=False)

print(f"Updated: {output}")
print(f"Monthly records: {len(monthly)}")
print(
    "Total recorded line value: "
    f"£{monthly['combined_recorded_line_value'].sum():,.2f}"
)

