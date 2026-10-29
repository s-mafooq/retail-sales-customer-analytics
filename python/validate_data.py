
from pathlib import Path
import pandas as pd

PROJECT_DIR = Path(__file__).resolve().parent.parent
RAW_FILE = PROJECT_DIR / "data" / "raw" / "Online Retail.xlsx"


def main():
    df = pd.read_excel(RAW_FILE)

    expected_columns = [
        "InvoiceNo",
        "StockCode",
        "Description",
        "Quantity",
        "InvoiceDate",
        "UnitPrice",
        "CustomerID",
        "Country",
    ]

    
    checks = {
        "Dataset is not empty": len(df) > 0,
        "Expected 8 columns": len(df.columns) == 8,
        "Column names match expected schema": list(df.columns) == expected_columns,
        "InvoiceDate is parsed as datetime": pd.api.types.is_datetime64_any_dtype(
            df["InvoiceDate"]
        ),
        "Quantity is numeric": pd.api.types.is_numeric_dtype(df["Quantity"]),
        "UnitPrice is numeric": pd.api.types.is_numeric_dtype(df["UnitPrice"]),
    }

    # Data-quality anomaly checks: report expected findings, don't delete rows.
    anomaly_checks = {
        "Missing CustomerID count matches baseline": int(
            df["CustomerID"].isna().sum()
        ) == 135080,
        "Negative quantity count matches baseline": int(
            (df["Quantity"] < 0).sum()
        ) == 10624,
        "Zero UnitPrice count matches baseline": int(
            (df["UnitPrice"] == 0).sum()
        ) == 2515,
    }


    print("RETAIL SALES ANALYTICS — VALIDATION")
    print("-" * 45)

    
    print("STRUCTURAL CHECKS")
    for name, passed in checks.items():
        print(f"{'PASS' if passed else 'FAIL'}: {name}")

    print("\nDATA-QUALITY BASELINE CHECKS")
    for name, passed in anomaly_checks.items():
        print(f"{'PASS' if passed else 'FAIL'}: {name}")

    failed = [
        name for name, passed in {**checks, **anomaly_checks}.items()
        if not passed
    ]

    total_checks = len(checks) + len(anomaly_checks)
    passed_count = total_checks - len(failed)

    print(f"\nChecks passed: {passed_count}/{total_checks}")

    if failed:
        raise SystemExit(
            "Validation failed. Review the checks above."
        )



if __name__ == "__main__":
    main()
