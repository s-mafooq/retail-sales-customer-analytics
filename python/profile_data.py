
from pathlib import Path
import pandas as pd

PROJECT_DIR = Path(__file__).resolve().parent.parent
RAW_FILE = PROJECT_DIR / "data" / "raw" / "Online Retail.xlsx"
REPORT_DIR = PROJECT_DIR / "reports"


def main():
    print("RETAIL SALES ANALYTICS — DATA PROFILE")
    print("-" * 45)

    REPORT_DIR.mkdir(exist_ok=True)
    df = pd.read_excel(RAW_FILE)

    # Missing-value profile
    missing_report = pd.DataFrame({
        "Column": df.columns,
        "Missing_Count": df.isna().sum().values,
        "Missing_Percent": (df.isna().mean() * 100).round(2).values,
    })

    missing_report.to_csv(
        REPORT_DIR / "missing_values_report.csv",
        index=False
    )

    # Transaction checks
    cancellation_mask = (
        df["InvoiceNo"].astype(str).str.startswith("C")
    )
    negative_quantity_mask = df["Quantity"] < 0

    quantity_counts = df["Quantity"].apply(
        lambda x: "Negative" if x < 0
        else "Zero" if x == 0
        else "Positive"
    ).value_counts()

    price_counts = df["UnitPrice"].apply(
        lambda x: "Negative" if x < 0
        else "Zero" if x == 0
        else "Positive"
    ).value_counts()

    duplicate_count = int(df.duplicated().sum())

    # Consolidated summary
    summary = [
        ("Total rows", len(df)),
        ("Total columns", len(df.columns)),
        ("Exact duplicate rows beyond first occurrence", duplicate_count),
        ("Cancellation-coded rows", int(cancellation_mask.sum())),
        ("Other invoice rows", int((~cancellation_mask).sum())),
        ("Negative quantities with C prefix",
         int((cancellation_mask & negative_quantity_mask).sum())),
        ("Negative quantities without C prefix",
         int(((~cancellation_mask) & negative_quantity_mask).sum())),
        ("C-prefixed rows with nonnegative quantity",
         int((cancellation_mask & (df["Quantity"] >= 0)).sum())),
        ("Earliest invoice date", str(df["InvoiceDate"].min())),
        ("Latest invoice date", str(df["InvoiceDate"].max())),
        ("Distinct calendar months",
         int(df["InvoiceDate"].dt.to_period("M").nunique())),
    ]

    for category, counts in [
        ("Quantity", quantity_counts),
        ("UnitPrice", price_counts),
    ]:
        for label in ["Negative", "Zero", "Positive"]:
            summary.append((
                f"{category} — {label.lower()}",
                int(counts.get(label, 0))
            ))

    summary_report = pd.DataFrame(
        summary,
        columns=["Metric", "Value"]
    )
    summary_report.to_csv(
        REPORT_DIR / "data_quality_summary.csv",
        index=False
    )

    print(f"Rows: {len(df):,}")
    print(f"Columns: {len(df.columns)}")
    print(f"Exact duplicate rows: {duplicate_count:,}")
    print(f"Cancellation-coded rows: {cancellation_mask.sum():,}")
    print(f"Missing-values report: {REPORT_DIR / 'missing_values_report.csv'}")
    print(f"Consolidated report: {REPORT_DIR / 'data_quality_summary.csv'}")


if __name__ == "__main__":
    main()
