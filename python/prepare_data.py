
from pathlib import Path
import pandas as pd

PROJECT_DIR = Path(__file__).resolve().parent.parent
RAW_FILE = PROJECT_DIR / "data" / "raw" / "Online Retail.xlsx"
PROCESSED_DIR = PROJECT_DIR / "data" / "processed"
REPORT_DIR = PROJECT_DIR / "reports"

OUTPUT_FILE = PROCESSED_DIR / "online_retail_flagged.parquet"
SUMMARY_FILE = REPORT_DIR / "preparation_summary.csv"


def main():
    print("RETAIL SALES ANALYTICS - DATA PREPARATION")
    print("-" * 50)

    # 1. Confirm source and load data
    if not RAW_FILE.exists():
        raise FileNotFoundError(f"Raw dataset not found: {RAW_FILE}")

    PROCESSED_DIR.mkdir(parents=True, exist_ok=True)
    REPORT_DIR.mkdir(parents=True, exist_ok=True)

    df = pd.read_excel(RAW_FILE)

        # Standardise text fields for consistent Parquet storage.
    for column in ["InvoiceNo", "StockCode", "Description", "Country"]:
        df[column] = df[column].astype("string")

    original_rows = len(df)

    print(f"Source file: {RAW_FILE.name}")
    print(f"Original rows: {original_rows:,}")
    print(f"Original columns: {len(df.columns)}")

    # 2. Record data-quality flags before changing any records
    df["IsExactDuplicate"] = df.duplicated(keep="first")
    df["HasMissingCustomerID"] = df["CustomerID"].isna()
    df["IsCancellationCoded"] = (
        df["InvoiceNo"].astype(str).str.startswith("C")
    )
    df["HasNegativeQuantity"] = df["Quantity"] < 0
    df["HasZeroUnitPrice"] = df["UnitPrice"] == 0
    df["HasNegativeUnitPrice"] = df["UnitPrice"] < 0
    df["HasMissingDescription"] = df["Description"].isna()

    # Negative quantities are not necessarily cancellation-coded
    df["NegativeQuantityWithoutCPrefix"] = (
        df["HasNegativeQuantity"] & ~df["IsCancellationCoded"]
    )

    # 3. Build a transparent quality summary
    summary = [
        ("Original rows", original_rows),
        ("Original columns", 8),
        ("Distinct invoice numbers", df["InvoiceNo"].nunique()),
        ("Distinct identifiable customers", df["CustomerID"].nunique()),
        ("Exact duplicate occurrences", int(df["IsExactDuplicate"].sum())),
        ("Rows with missing CustomerID", int(df["HasMissingCustomerID"].sum())),
        ("Cancellation-coded rows", int(df["IsCancellationCoded"].sum())),
        ("Negative quantity rows", int(df["HasNegativeQuantity"].sum())),
        (
            "Negative quantities with C prefix",
            int((df["HasNegativeQuantity"] & df["IsCancellationCoded"]).sum()),
        ),
        (
            "Negative quantities without C prefix",
            int(df["NegativeQuantityWithoutCPrefix"].sum()),
        ),
        ("Zero UnitPrice rows", int(df["HasZeroUnitPrice"].sum())),
        ("Negative UnitPrice rows", int(df["HasNegativeUnitPrice"].sum())),
        ("Missing Description rows", int(df["HasMissingDescription"].sum())),
        ("Earliest invoice date", str(df["InvoiceDate"].min())),
        ("Latest invoice date", str(df["InvoiceDate"].max())),
        (
            "Distinct calendar months",
            int(df["InvoiceDate"].dt.to_period("M").nunique()),
        ),
    ]

    summary_df = pd.DataFrame(summary, columns=["Metric", "Value"])
    summary_df.to_csv(SUMMARY_FILE, index=False)

    # 4. Preserve every source row; only add diagnostic columns
    if len(df) != original_rows:
        raise ValueError("Row count changed unexpectedly.")

    # 5. Save the separate processed dataset
    try:
        df.to_parquet(OUTPUT_FILE, index=False)
    except ImportError as exc:
        raise SystemExit(
            "Parquet support is missing. Install it with:\n"
            "python -m pip install pyarrow"
        ) from exc

    # 6. Confirm the saved output can be read back
    check_df = pd.read_parquet(OUTPUT_FILE)

    if len(check_df) != original_rows:
        raise ValueError("Saved dataset row count does not match source.")

    print("\nDATA QUALITY SUMMARY")
    print("-" * 50)

    for metric, value in summary:
        print(f"{metric}: {value:,}" if isinstance(value, int) else f"{metric}: {value}")

    print("\nOUTPUT VALIDATION")
    print(f"Rows preserved: {len(check_df):,} / {original_rows:,}")
    print(f"Columns including flags: {len(check_df.columns)}")
    print(f"Processed dataset: {OUTPUT_FILE}")
    print(f"Summary report: {SUMMARY_FILE}")
    print("Status: SUCCESS")


if __name__ == "__main__":
    main()
