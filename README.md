# Retail Sales & Customer Behaviour Analytics

An end-to-end retail analytics portfolio project using Python, SQL, Excel, and Power BI to investigate transaction data, assess data quality, and communicate evidence-based business findings.

## 1. Project Overview

### Objective

Build a reproducible analytics workflow that transforms raw retail transactions into validated analytical datasets and a business intelligence dashboard.

The project focuses on data quality, transparent metric definitions, product performance, monthly trends, and geographic sales patterns.

### Dataset

- **Source:** [UCI Machine Learning Repository — Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Period:** 1 December 2010 – 9 December 2011
- **Original records:** 541,909
- **Original columns:** 8
- **Domain:** Online retail and e-commerce

The dataset contains invoice-level product line items, quantities, unit prices, customer identifiers, timestamps, and countries.

### Technology Stack

- **Python:** Data profiling, validation, preparation, and CSV exports using pandas.
- **SQL:** Analytical queries and aggregations using DuckDB.
- **Excel:** Data-quality inspection and duplicate analysis.
- **Power BI:** KPI cards, monthly trends, and country-level visualisations.

## 2. Project Structure

```text
retail-sales-analytics/
├── data/
│   ├── raw/
│   │   └── Online Retail.xlsx
│   └── processed/
│       ├── online_retail_flagged.parquet
│       └── analysis_exports/
│           ├── monthly_sales_summary.csv
│           └── country_sales_summary.csv
├── python/
│   ├── profile_data.py
│   ├── validate_data.py
│   ├── prepare_data.py
│   └── export_analysis.py
├── sql/
│   ├── 01_profile_processed_data.sql
│   ├── 02_monthly_sales.sql
│   ├── 03_monthly_invoice_metrics.sql
│   ├── 04_transaction_type_summary.sql
│   ├── 05_data_quality_flag_summary.sql
│   ├── 06_sales_metric_comparison.sql
│   ├── 07_top_products.sql
│   ├── 08_top_merchandise_products.sql
│   ├── 09_investigate_stockcode_23843.sql
│   ├── 10_product_cancellation_impact.sql
│   ├── 11_net_recorded_product_value.sql
│   ├── 12_country_sales.sql
│   └── 13_country_sales_share.sql
├── reports/
│   ├── missing_values_report.csv
│   ├── data_quality_summary.csv
│   ├── data_quality_decisions.csv
│   └── preparation_summary.csv
├── powerbi/
│   └── Retail_Sales_and_Customer_Analytics.pbix
└── README.md
```

## 3. Data Quality Assessment

The original dataset was profiled before preparation. The preparation pipeline preserves the source records and adds data-quality flags rather than silently deleting potentially meaningful transactions.

| Check | Observed result |
|---|---:|
| Original rows | 541,909 |
| Original columns | 8 |
| Exact duplicate occurrences beyond first instances | 5,268 |
| Missing `CustomerID` | 135,080 (24.93%) |
| Missing `Description` | 1,454 |
| Negative quantities | 10,624 |
| Zero unit prices | 2,515 |
| Negative unit prices | 2 |
| Cancellation-coded invoice rows | 9,288 |
| Distinct invoices | 25,900 |
| Distinct identifiable customers | 4,372 |

### Preparation approach

The processed Parquet dataset retains all 541,909 source rows and all eight original fields. Eight additional flags record potential data-quality conditions:

- `IsExactDuplicate`
- `HasMissingCustomerID`
- `IsCancellationCoded`
- `HasNegativeQuantity`
- `HasZeroUnitPrice`
- `HasNegativeUnitPrice`
- `HasMissingDescription`
- `NegativeQuantityWithoutCPrefix`

`IsExactDuplicate` flags duplicate occurrences after the first instance of an exact row. The flag is not, by itself, proof that a transaction should be removed.

### Important observations

- All 9,288 cancellation-coded rows have negative quantities.
- A further 1,336 negative-quantity rows do not have a `C`-prefixed invoice number.
- Missing customer IDs are retained for transaction-level analysis, but customer-level metrics must acknowledge that these customers cannot be identified.
- Some stock codes represent postage, manual adjustments, discounts, samples, or other non-standard transactions. These require explicit treatment rather than automatic classification as merchandise.
- Two negative unit-price rows relate to bad-debt adjustments. They are flagged for review rather than silently removed.
- Stock code `23843` has a positive transaction of 80,995 units and a matching cancellation of −80,995 units for the same customer and price, recorded 12 minutes apart. Their recorded line values offset each other. This illustrates why positive-only rankings can be misleading.

## 4. Metric Definitions and Limitations

### Recorded Line Value — All Source Rows

**Definition:** Sum of `Quantity × UnitPrice` across all original rows.

- Rows: 541,909
- Recorded line value: **£9,747,747.93**

This is a descriptive total across the source records. It includes duplicate occurrences, cancellation-coded lines, returns, zero-price lines, and unusual adjustments. It is not audited net revenue.

### Provisional Positive-Quantity Measure

**Definition:** Sum of `Quantity × UnitPrice` where quantity and unit price are positive, excluding cancellation-coded invoices and exact duplicate occurrences.

- Rows: 524,878
- Recorded line value: **£10,642,110.80**

This is a provisional analytical measure, not audited net revenue. Its value exceeds the all-row total because negative adjustments are excluded. The duplicate-exclusion rule is a modelling decision that warrants sensitivity testing.

### Combined Recorded Line Value in the Dashboard

The current Power BI country and monthly summaries use the following rules:

- Exclude occurrences flagged as exact duplicates.
- Exclude stock codes `DOT`, `POST`, and `M` from the current analysis.
- Retain negative quantities so cancellation-coded amounts can offset positive amounts.
- Calculate line value as `Quantity × UnitPrice`.

This produces a **combined recorded line value** for the selected rows. It is not audited net revenue or profit. The three stock-code exclusions are explicit analytical choices, not a claim that every other non-merchandise code has been fully resolved.

### Other Limitations

- The dataset does not provide product costs, so profit and margin cannot be calculated.
- December 2010 and December 2011 are partial months. December 2011 data ends on 9 December.
- The source data has not been reconciled against accounting records.
- Customer IDs are missing for approximately one quarter of the rows, limiting customer-level analysis.
- Invoice counts and customer counts depend on the chosen aggregation level; summing monthly distinct counts would double-count entities appearing in multiple months.

## 5. Business Analysis Completed

### Monthly Trend Analysis

Monthly summaries were generated using DuckDB and exported for Power BI.

Observed pattern in the current combined recorded line value measure:

- November 2011 is the highest recorded month at approximately **£1.46 million**.
- October 2011 is approximately **£1.07 million**.
- September 2011 is approximately **£1.02 million**.
- December 2011 is approximately **£433,668**, but this is a partial month and is not directly comparable with complete months.

The increase from September to November coincides with higher invoice counts. These are descriptive patterns; the analysis does not establish why they occurred.

### Country Analysis

The country summary contains 38 country or region categories.

| Rank | Country/region | Combined recorded line value | Share of recorded value |
|---:|---|---:|---:|
| 1 | United Kingdom | £8,027,793.46 | 84.30% |
| 2 | Netherlands | £283,273.14 | 2.97% |
| 3 | EIRE | £264,120.51 | 2.77% |
| 4 | Germany | £200,619.66 | 2.11% |
| 5 | France | £182,262.60 | 1.91% |
| 6 | Australia | £136,922.50 | 1.44% |

The UK dominates the current measure, accounting for approximately 84.3% of combined recorded line value under the project's current exclusions. The Netherlands is the second-largest market by this measure.

These results describe the dataset, not necessarily the retailer's complete market performance or profitability.

### Product Analysis

Product rankings were investigated using both positive-quantity measures and combined recorded line value.

The investigation identified a large positive and cancellation-coded transaction pair for stock code `23843` (`PAPER CRAFT, LITTLE BIRDIE`). The two line values offset each other, demonstrating the importance of handling returns and cancellations before interpreting product rankings.

The most frequently recorded product description is used in the product-ranking query to reduce the risk of operational notes such as “damaged” or “website fixed” being selected as the product name.

## 6. Power BI Dashboard

**File:** `powerbi/Retail_Sales_and_Customer_Analytics.pbix`

The current report includes:

1. **KPI cards**
   - Combined recorded line value: approximately £9.52 million
   - Distinct invoices: 25,476
   - Identifiable customers: 4,371

2. **Monthly trend**
   - Monthly combined recorded line value from December 2010 to December 2011.

3. **Country contribution**
   - Country share of combined recorded line value.

4. **Top 10 markets**
   - Countries ranked by combined recorded line value.

The dashboard KPI values differ from the original-source profile because the dashboard applies its documented row and stock-code exclusions. The invoice and customer counts are aggregated from the country summary.

## 7. Reproducibility

The workflow uses Python for preparation and exports and DuckDB for SQL analysis.

From the project root, with the virtual environment activated:

```powershell
python python/profile_data.py
python python/validate_data.py
python python/prepare_data.py
python python/export_analysis.py
```

Individual SQL queries can be executed against the processed Parquet dataset using DuckDB. Keep `data/raw/Online Retail.xlsx` unchanged so that preparation and analytical results can be reproduced from the original source.

## 8. Remaining Work

The project is still in progress. Planned next steps include:

- Final dashboard formatting and documentation.
- Repeat-purchase and customer-behaviour analysis.
- Further validation of non-merchandise stock codes and metric sensitivity.
- Exporting supporting charts or screenshots for the portfolio.
- Adding evidence-based recommendations once the relevant analyses are complete.
- Publishing a clean repository with data-download instructions and reproducible setup steps.

## 9. Key Learning Outcomes

This project demonstrates practical experience with:

- Profiling transactional datasets and quantifying data-quality issues.
- Building a reproducible Python data-preparation pipeline.
- Using SQL for aggregations, ranking, and analytical investigation.
- Validating analytical results across tools.
- Designing Power BI KPI cards and business charts.
- Documenting metric definitions, exclusions, uncertainty, and limitations.

**Interpretation principle:** All findings should be presented as evidence from the analysed dataset. Recorded line value must not be described as audited revenue, profit, or margin.
