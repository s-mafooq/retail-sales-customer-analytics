import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_FILE = ROOT / "reports" / "business_insights.csv"
MD_FILE = ROOT / "reports" / "business_insights_and_recommendations.md"
SQL_DIR = ROOT / "sql"

EXPECTED_IDS = {f"BI{i:02d}" for i in range(1, 8)}
errors = []
warnings = []

def check(condition, message):
    status = "PASS" if condition else "FAIL"
    print(f"{status}: {message}")
    if not condition:
        errors.append(message)

print("BUSINESS INSIGHTS REGISTER VALIDATION")
print("=" * 45)

# CSV structure
check(CSV_FILE.exists(), "CSV register exists")
check(MD_FILE.exists(), "Markdown report exists")

if not CSV_FILE.exists() or not MD_FILE.exists():
    raise SystemExit(1)

with CSV_FILE.open("r", encoding="utf-8-sig", newline="") as f:
    reader = csv.DictReader(f)
    rows = list(reader)
    fields = set(reader.fieldnames or [])

required_fields = {
    "insight_id", "business_insight", "supporting_evidence",
    "sql_sources", "interpretation", "recommendation",
    "success_kpi", "limitation"
}

check(required_fields.issubset(fields), "All required CSV columns exist")
check(len(rows) == 7, "Exactly seven insight records exist")

ids = [row.get("insight_id", "") for row in rows]
check(set(ids) == EXPECTED_IDS, "BI01–BI07 are all present")
check(len(ids) == len(set(ids)), "Insight IDs are unique")

# SQL references
print("\nSQL REFERENCE CHECK")
for row in rows:
    insight_id = row.get("insight_id", "")
    sources = [
        item.strip()
        for item in row.get("sql_sources", "").split(";")
        if item.strip()
    ]

    check(bool(sources), f"{insight_id} has SQL references")

    for source in sources:
        check(
            (SQL_DIR / source).is_file(),
            f"{insight_id}: {source} exists"
        )

# BI05 must use the reconciled queries
bi05 = next((r for r in rows if r.get("insight_id") == "BI05"), {})
bi05_sources = bi05.get("sql_sources", "")

check(
    "24_monthly_filtered_sales.sql" in bi05_sources
    and "25_monthly_filtered_invoice_metrics.sql" in bi05_sources,
    "BI05 references Queries 24 and 25"
)
check(
    "03_monthly_invoice_metrics.sql" not in bi05_sources
    and "03_monthly_sales" not in bi05_sources,
    "BI05 does not reference the inconsistent unfiltered monthly query"
)

# Key caveats in the CSV
print("\nLIMITATION CHECK")
for insight_id, phrases in {
    "BI01": ["calendar-day boundaries", "deterministic tie-break"],
    "BI02": ["CustomerID", "lifetime value"],
    "BI03": ["cumulative recorded value", "does not establish causation"],
    "BI04": ["multiple countries", "cancellation-coded rows"],
    "BI05": ["not audited net revenue", "9 December"],
    "BI06": ["left-censored", "September 2011", "continuous retention"],
    "BI07": ["first observed", "reactivation", "December 2011 is partial"],
}.items():
    row = next((r for r in rows if r.get("insight_id") == insight_id), {})
    limitation = row.get("limitation", "").lower()
    for phrase in phrases:
        check(
            phrase.lower() in limitation,
            f"{insight_id} limitation includes: {phrase}"
        )

# Markdown report
print("\nMARKDOWN REPORT CHECK")
markdown = MD_FILE.read_text(encoding="utf-8")

for i in range(1, 8):
    heading = f"### BI{i:02d}"
    check(heading in markdown, f"Markdown contains {heading}")

for section in [
    "Consolidated Recommendations",
    "Measurement and Validation Principles",
    "Overall Conclusion",
]:
    check(section in markdown, f"Markdown contains {section}")

check(
    "November 2011 recorded £1,409,671.81" in markdown
    and "3,416 distinct invoices" in markdown
    and "£412.67 per invoice" in markdown,
    "Markdown contains complete BI05 evidence"
)

print("\n" + "=" * 45)
print(f"Checks failed: {len(errors)}")
print(f"Warnings: {len(warnings)}")

if errors:
    print("\nValidation failed. Correct the issues above.")
    raise SystemExit(1)

print("\nAll validation checks passed.")
