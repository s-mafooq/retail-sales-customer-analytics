
from pathlib import Path
import duckdb

ROOT = Path(__file__).resolve().parent.parent
DATA_FILE = ROOT / "data" / "processed" / "online_retail_flagged.parquet"
SQL_FILE = ROOT / "sql" / "15_purchase_frequency_distribution.sql"
OUTPUT_DIR = ROOT / "data" / "processed" / "analysis_exports"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

query = SQL_FILE.read_text(encoding="utf-8")

with duckdb.connect() as con:
    result = con.execute(query).fetchdf()

output_file = OUTPUT_DIR / "purchase_frequency_summary.csv"
result.to_csv(output_file, index=False)

print(f"Exported {len(result)} frequency bands")
print(f"File: {output_file}")
print(result.to_string(index=False))
