# Retail Sales & Customer Behaviour Analytics

An end-to-end retail analytics portfolio project using **Python, SQL, Excel and Power BI** to investigate transactional data, assess data quality, analyse customer purchasing behaviour and translate findings into evidence-based business recommendations.

The project follows a reproducible analytical workflow, from raw data profiling and preparation to SQL analysis, metric reconciliation, customer behaviour analysis and interactive Power BI reporting.

> **Analytical principle:** All findings are descriptive observations from the analysed dataset. Recorded line value must not be interpreted as audited revenue, profit, margin or customer lifetime value.

## Project Overview

| Category | Details |
|---|---|
| Project domain | Retail and E-commerce Analytics |
| Dataset | UCI Online Retail |
| Observation period | 1 December 2010 – 9 December 2011 |
| Original records | 541,909 |
| Original columns | 8 |
| Programming | Python, pandas |
| Database and analysis | DuckDB SQL |
| Data inspection | Microsoft Excel |
| Visualisation | Power BI |
| Version control | Git and GitHub |

### Business questions

The project investigates the following questions:

1. What data-quality issues exist in the original transactional dataset?
2. How does recorded sales value vary across months?
3. Which countries and merchandise products contribute most to recorded value?
4. How frequently do customers make repeat purchases?
5. How long does it take observed repeat purchasers to make a second purchase?
6. How concentrated is recorded customer value?
7. How does customer activity vary across acquisition cohorts and calendar months?

### Key findings

| Finding | Result |
|---|---:|
| Dashboard combined recorded line value | £9,522,565.02 |
| Distinct invoices under dashboard filters | 25,476 |
| Identifiable customers | 4,363 |
| Qualifying customer-analysis population | 4,335 |
| Repeat purchasers among qualifying customers | 65.28% |
| Recorded customer value represented by the top 10% | 61.43% |
| Recorded customer value represented by repeat purchasers | 92.83% |
| Second purchase within 30 days among observed repeat purchasers | 33.57% |
| Returning-customer share in November 2011 | 80.55% |

These metrics use different analytical populations and filters. Their definitions and limitations are documented in the sections below.

## 1. Dataset

- **Source:** [UCI Machine Learning Repository – Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Period:** 1 December 2010 – 9 December 2011.
- **Original records:** 541,909.
- **Original columns:** 8.
- **Domain:** Online retail and e-commerce.

Each row represents a product line item, not necessarily a complete order or invoice. An invoice can contain multiple product rows, so line-item counts and invoice counts must not be treated as interchangeable.

### Technology stack

| Technology | Application |
|---|---|
| Python | Data profiling, validation, preparation and analytical exports |
| pandas | Data manipulation and reporting |
| DuckDB SQL | Aggregations, ranking, reconciliation and cohort analysis |
| Excel | Data-quality inspection and duplicate analysis |
| Power BI | Interactive dashboards and analytical visualisations |
| Git and GitHub | Version control and project documentation |

## 2. Project Structure

The following structure describes the project workspace. Raw data and generated analytical assets may be excluded from Git through `.gitignore`.

```text
retail-sales-analytics/
├── data/
│   ├── raw/
│   │   └── Online Retail.xlsx
│   └── processed/
│       ├── online_retail_flagged.parquet
│       └── analysis_exports/
│           ├── monthly_sales_summary.csv
│           ├── country_sales_summary.csv
│           ├── purchase_frequency_summary.csv
│           ├── customer_kpi_summary.csv
│           ├── monthly_customer_activity.csv
│           ├── second_purchase_time_bands.csv
│           ├── customer_value_comparison.csv
│           ├── customer_value_concentration.csv
│           ├── customer_cohort_retention.csv
│           └── cohort_retention_comparison.csv
├── python/
│   ├── profile_data.py
│   ├── validate_data.py
│   ├── prepare_data.py
│   ├── export_analysis.py
│   ├── export_purchase_frequency.py
│   ├── export_monthly_sales.py
│   └── validate_business_insights_register.py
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
│   ├── 13_country_sales_share.sql
│   ├── 14_repeat_purchase_analysis.sql
│   ├── 15_purchase_frequency_distribution.sql
│   ├── 16_customer_count_reconciliation.sql
│   ├── 17_monthly_customer_activity.sql
│   ├── 18_time_to_second_purchase.sql
│   ├── 19_second_purchase_time_bands.sql
│   ├── 20_customer_value_comparison.sql
│   ├── 21_customer_value_concentration.sql
│   ├── 22_customer_cohort_retention.sql
│   ├── 23_cohort_retention_comparison.sql
│   ├── 24_monthly_filtered_sales.sql
│   └── 25_monthly_filtered_invoice_metrics.sql
├── reports/
│   ├── missing_values_report.csv
│   ├── data_quality_summary.csv
│   ├── data_quality_decisions.csv
│   ├── preparation_summary.csv
│   ├── business_insights.csv
│   └── business_insights_and_recommendations.md
├── powerbi/
│   └── Retail_Sales_and_Customer_Analytics.pbix
├── screenshots/
│   ├── executive_overview.png
│   ├── customer_behaviour.png
│   └── customer_activity.png
├── README.md
└── .gitignore
```

The original dataset is available from UCI. The preparation workflow creates the processed Parquet dataset, and the export scripts regenerate the analytical CSV files. Generated data assets are not required to be committed if they are excluded by `.gitignore`.

## 3. Data Quality Assessment

The original dataset was profiled before preparation. The preparation pipeline preserves the original records and adds data-quality flags rather than silently deleting potentially meaningful transactions.

### 3.1 Initial data profile

| Check | Observed result |
|---|---:|
| Original rows | 541,909 |
| Original columns | 8 |
| Exact duplicate occurrences beyond first instances | 5,268 |
| Missing CustomerID | 135,080 (24.93%) |
| Missing Description | 1,454 |
| Negative quantities | 10,624 |
| Zero unit prices | 2,515 |
| Negative unit prices | 2 |
| C-prefixed invoice rows | 9,288 |
| Distinct invoices | 25,900 |
| Distinct identifiable customers | 4,372 |

### 3.2 Data preparation and quality flags

The processed Parquet dataset retains all 541,909 source rows and all eight original fields. Eight additional flags identify potential data-quality conditions:

- `IsExactDuplicate`
- `HasMissingCustomerID`
- `IsCancellationCoded`
- `HasNegativeQuantity`
- `HasZeroUnitPrice`
- `HasNegativeUnitPrice`
- `HasMissingDescription`
- `NegativeQuantityWithoutCPrefix`

`IsExactDuplicate` flags later occurrences of an exact duplicate row, retaining the first occurrence. It identifies repeated records but does not, by itself, establish that a record should be excluded from every analysis.

### 3.3 Important data-quality findings

- All 9,288 C-prefixed invoice rows have negative quantities.
- A further 1,336 negative-quantity rows do not have a C-prefixed invoice number.
- Missing CustomerIDs affect 24.93% of the original records.
- There are 2,515 zero-unit-price rows.
- The two negative-unit-price records relate to bad-debt adjustments, with a unit price of -£11,062.06 each.
- Some stock codes represent postage, manual adjustments, discounts, samples or other non-standard transactions. These require explicit treatment rather than automatic classification as merchandise.

### 3.4 Transaction investigation: stock code 23843

A transaction-level investigation identified a cancellation pair for `PAPER CRAFT, LITTLE BIRDIE`:

- Original transaction: 80,995 units at £2.08.
- Matching cancellation: -80,995 units at £2.08.
- Both transactions relate to the same customer.
- The cancellation was recorded 12 minutes after the original transaction.
- The two recorded line values offset each other.

This demonstrates why positive-only product rankings can overstate recorded sales activity when cancellations and returns are ignored.

## 4. Metric Definitions and Analytical Rules

The project uses multiple analytical datasets. Their figures are not interchangeable because they apply different filters and answer different questions.

### 4.1 All-source-row recorded line value

**Definition:** Sum of `Quantity × UnitPrice` across all original source rows.

| Metric | Result |
|---|---:|
| Rows | 541,909 |
| Combined recorded line value | £9,747,747.93 |

This descriptive measure includes duplicate occurrences, cancellations, returns, zero-price lines and unusual adjustments.

It is not audited net revenue.

### 4.2 Provisional positive-quantity measure

**Definition:** Sum of `Quantity × UnitPrice` where quantity and unit price are positive, excluding cancellation-coded invoices and later exact duplicate occurrences.

| Metric | Result |
|---|---:|
| Rows | 524,878 |
| Recorded line value | £10,642,110.80 |

This is a provisional analytical measure, not audited net revenue. It exceeds the all-source-row total because negative adjustments and cancellation-coded invoices are excluded.

The result is sensitive to the selected exclusion rules.

### 4.3 Dashboard combined recorded line value

The main dashboard KPI and reconciled monthly sales chart use the following rules:

- Exclude later exact duplicate occurrences.
- Exclude stock codes `DOT`, `POST` and `M`.
- Retain negative quantities so cancellation-coded values can offset positive values.
- Calculate recorded line value as `Quantity × UnitPrice`.

| Metric | Result |
|---|---:|
| Retained line-item rows | 534,109 |
| Distinct invoices | 25,476 |
| Identifiable customers | 4,363 |
| Combined recorded line value | **£9,522,565.02** |

This is a filtered combined recorded line value, not audited net revenue, profit or margin.

The stock-code exclusions are explicit modelling decisions. They do not establish that every remaining stock code represents a conventional merchandise product.

### 4.4 Customer-analysis population

Customer behaviour analysis applies a more restrictive transaction filter:

- Exclude later exact duplicate occurrences.
- Exclude stock codes `DOT`, `POST` and `M`.
- Require a non-null CustomerID.
- Exclude cancellation-coded invoice rows.
- Require positive quantity and positive unit price.

| Metric | Result |
|---|---:|
| Global identifiable customers | 4,363 |
| Customers with qualifying purchases | 4,335 |
| Customers without qualifying purchases | 28 |

The customer-analysis population must not be confused with the global identifiable customer KPI.

The sum of country-level distinct customer counts is 4,371 because eight customers appear in multiple countries. The global distinct customer count remains 4,363.

### 4.5 Customer-analysis value

Customer-level value is calculated using the qualifying customer-analysis population and the recorded line value of its included transactions.

**Total qualifying customer value: £8,744,078.64.**

This differs from the £9,522,565.02 dashboard KPI because customer analysis applies additional customer and transaction filters.

### 4.6 Monthly sales reconciliation

The original `02_monthly_sales.sql` query calculates recorded line value across all source rows. It is retained for comparison and data-quality investigation.

The dashboard monthly trend uses `24_monthly_filtered_sales.sql`, which applies the same duplicate and stock-code exclusions as the dashboard KPI.

The companion query, `25_monthly_filtered_invoice_metrics.sql`, applies the same filters and calculates distinct invoice volume and average recorded value per invoice for each month.

Both queries retain cancellation-coded rows and negative quantities while excluding later exact duplicate occurrences and stock codes `DOT`, `POST` and `M`.

The reconciled monthly query and exported CSV return 13 months and a total of **£9,522,565.02**, matching the global dashboard KPI exactly. Query 25 also reconciles to the same total, with a difference of **£0.00**.

This ensures the monthly trend, invoice volume and average recorded invoice value use consistent transaction filters.

The average recorded value per invoice is not a conventional clean average order value because the underlying population retains cancellation-coded rows and negative quantities.

### Other analytical limitations

- The dataset does not contain product costs, so profit and gross margin cannot be calculated.
- December 2010 and December 2011 are partial months.
- December 2011 observations end on 9 December.
- The dataset has not been reconciled against accounting records.
- Missing CustomerIDs limit customer-level analysis.
- Customer and invoice counts depend on aggregation level. Summing distinct counts across months or countries can double-count entities.

## 5. Business Analysis and Findings

### 5.1 Monthly sales analysis

Monthly sales summaries were generated using DuckDB. The reconciled dashboard measure excludes later exact duplicate occurrences and stock codes `DOT`, `POST` and `M`, while retaining negative quantities.

| Month | Combined recorded line value |
|---|---:|
| December 2010 | £717,720.33 |
| January 2011 | £544,664.56 |
| February 2011 | £486,858.17 |
| March 2011 | £668,444.80 |
| April 2011 | £480,123.29 |
| May 2011 | £717,531.98 |
| June 2011 | £712,694.33 |
| July 2011 | £666,328.39 |
| August 2011 | £665,644.60 |
| September 2011 | £997,514.06 |
| October 2011 | £1,045,297.89 |
| November 2011 | **£1,409,671.81** |
| December 2011 | £410,070.81 |

November 2011 is the highest recorded month under this measure.

December 2011 is incomplete, with observations ending on 9 December. It should not be compared directly with full calendar months.

These are descriptive findings. The analysis does not establish the causes of monthly changes.

### 5.2 Country analysis

The country summary contains 38 country or region categories.

The following figures use the dashboard's filtered combined recorded line value measure.

| Rank | Country/region | Combined recorded line value | Share |
|---:|---|---:|---:|
| 1 | United Kingdom | £8,027,793.46 | 84.30% |
| 2 | Netherlands | £283,273.14 | 2.97% |
| 3 | EIRE | £264,120.51 | 2.77% |
| 4 | Germany | £200,619.66 | 2.11% |
| 5 | France | £182,262.60 | 1.91% |
| 6 | Australia | £136,922.50 | 1.44% |

The UK accounts for approximately 84.3% of combined recorded line value under the selected exclusions.

These results describe the analysed dataset, not necessarily the retailer's complete market performance or profitability.

### 5.3 Product analysis

Product rankings were investigated using positive-quantity and net recorded product-value approaches.

High-value merchandise products included:

- REGENCY CAKESTAND 3 TIER.
- PARTY BUNTING.
- WHITE HANGING HEART T-LIGHT HOLDER.
- JUMBO BAG RED RETROSPOT.
- RABBIT NIGHT LIGHT.

The product analysis also investigated stock code `23843`, demonstrating how a large cancellation can materially change the interpretation of a product's positive transaction value.

Product value should not be confused with product profitability because cost data is unavailable.

### 5.4 Purchase frequency and repeat purchasing

Customer purchase frequency was calculated using qualifying identifiable customers.

| Purchase frequency | Customers | Share |
|---|---:|---:|
| 1 invoice | 1,505 | 34.72% |
| 2–3 invoices | 1,334 | 30.77% |
| 4–5 invoices | 631 | 14.56% |
| 6–10 invoices | 533 | 12.30% |
| 11+ invoices | 332 | 7.66% |
| **Total** | **4,335** | **100%** |

Key findings:

- One-time purchasers: 1,505.
- Repeat purchasers: 2,830.
- Repeat purchaser share: 65.28%.
- One-time purchaser share: 34.72%.
- Customers with six or more invoices: approximately 19.96%.

A repeat purchaser is defined as a qualifying customer with more than one distinct qualifying invoice.

Repeat purchasing is an observed transaction pattern, not proof of customer loyalty.

### 5.5 Monthly customer activity

Monthly activity distinguishes between:

- **New customers:** customers whose first qualifying purchase observed in the dataset occurred in that month.
- **Returning customers:** customers whose first observed qualifying purchase occurred in an earlier month and who were active again in the current month.

Selected findings:

| Month | Active customers | New customers | Returning customers | Returning share |
|---|---:|---:|---:|---:|
| January 2011 | 739 | 416 | 323 | 43.71% |
| March 2011 | 973 | 452 | 521 | 53.55% |
| June 2011 | 990 | 242 | 748 | 75.56% |
| September 2011 | 1,261 | 299 | 962 | 76.29% |
| November 2011 | 1,661 | 323 | 1,338 | 80.55% |
| December 2011 | 615 | 41 | 574 | 93.33% |

November 2011 has the highest observed active customer count at 1,661.

Returning-customer share generally increased over the observed period, although it fluctuated. December 2011 is incomplete, so its 93.33% returning-customer share should not be interpreted as evidence of a sudden improvement.

The term "new customer" refers to first observed activity in the available dataset, not necessarily the customer's first-ever purchase.

### 5.6 Time to second purchase

The analysis measures the time between a customer's first and second qualifying purchases.

A total of 2,830 customers had an observed second qualifying purchase.

| Time to second purchase | Customers | Share |
|---|---:|---:|
| 0–7 days | 407 | 14.38% |
| 8–30 days | 543 | 19.19% |
| 31–60 days | 611 | 21.59% |
| 61–90 days | 351 | 12.40% |
| 91–180 days | 602 | 21.27% |
| More than 180 days | 316 | 11.17% |

Key findings:

- 33.57% of observed repeat purchasers made their second purchase within 30 days.
- 55.16% did so within 60 days.
- 67.56% did so within 90 days.
- The largest individual time band was 31–60 days.

The analysis excludes one-time purchasers who did not make a second qualifying purchase during the observation period. It therefore describes the timing distribution among observed repeat purchasers, not the entire customer population.

Calendar-day boundaries are used; this is not necessarily elapsed 24-hour timing.

### 5.7 Customer value comparison

One-time and repeat purchasers were compared using qualifying recorded customer value.

| Metric | One-time purchasers | Repeat purchasers |
|---|---:|---:|
| Customers | 1,505 | 2,830 |
| Customer share | 34.72% | 65.28% |
| Total recorded value | £627,166.70 | £8,116,911.94 |
| Average recorded value/customer | £416.72 | £2,868.17 |
| Median recorded value/customer | £255.91 | £1,138.80 |
| Average invoices/customer | 1.00 | 5.98 |
| Median invoices/customer | 1 | 4 |

Repeat purchasers account for 92.83% of the qualifying recorded customer value.

Their average recorded value per customer is approximately 6.88 times that of one-time purchasers.

This is an association, not evidence that repeat purchasing causes higher customer value. Repeat purchasers have more transactions through which to generate recorded value.

These figures are not customer lifetime value or customer profitability.

### 5.8 Customer value concentration

Customers were ranked by qualifying recorded value and grouped into four segments.

| Customer segment | Customers | Recorded value | Share of value |
|---|---:|---:|---:|
| Top 10% | 434 | £5,371,248.95 | 61.43% |
| Next 10% | 433 | £1,152,565.03 | 13.18% |
| Next 30% | 1,301 | £1,534,952.47 | 17.55% |
| Bottom 50% | 2,167 | £685,312.19 | 7.84% |
| **Total** | **4,335** | **£8,744,078.64** | **100%** |

The top 20% of customers account for 74.61% of qualifying recorded value.

The bottom 50% account for 7.84%.

This indicates a highly concentrated distribution of recorded customer value. It does not establish profitability, acquisition cost or customer loss risk.

### 5.9 Customer cohort activity and retention

Customers were assigned to cohorts based on the month of their first observed qualifying purchase.

Retention measures the percentage of each cohort that was active in a subsequent calendar month.

Selected Month 2 and Month 3 results:

| Cohort | Cohort size | Month 2 | Month 3 |
|---|---:|---:|---:|
| December 2010 | 885 | 36.50% | 32.32% |
| January 2011 | 416 | 21.88% | 26.68% |
| February 2011 | 380 | 18.68% | 18.68% |
| March 2011 | 452 | 14.82% | 25.22% |
| April 2011 | 300 | 21.00% | 20.33% |
| May 2011 | 284 | 19.01% | 17.25% |
| June 2011 | 242 | 17.36% | 15.70% |
| July 2011 | 187 | 17.65% | 20.32% |
| August 2011 | 169 | 20.12% | 24.26% |
| September 2011 | 299 | 23.41% | 30.10% |

Important methodological considerations:

- The comparison includes ten cohorts with sufficient follow-up for both Month 2 and Month 3.
- December 2010 is left-censored because the dataset begins in December 2010. Some customers may have purchased before the observation period.
- December 2011 is a partial month.
- Later cohorts have fewer observable months.
- Monthly cohort activity is not continuous retention. A customer can skip a month and return later, so retention can increase in subsequent months.
- Retention differences should not be interpreted as a consistent improvement or deterioration without further investigation.

The cohort analysis assigned all 4,335 qualifying customers to exactly one cohort.

### 5.10 Business insights and recommendations

The analysis was translated into seven documented business insights, each linked to supporting SQL queries, quantitative evidence, interpretation, recommendations, success measures and analytical limitations.

| ID | Business area | Main finding |
|---|---|---|
| BI01 | Second-purchase behaviour | 33.57% of observed repeat purchasers made a second purchase within 30 days. |
| BI02 | Customer value concentration | The top 10% of qualifying customers account for 61.43% of recorded customer value. |
| BI03 | One-time vs repeat purchasers | Repeat purchasers account for 92.83% of qualifying recorded customer value. |
| BI04 | Geographic concentration | The UK accounts for 84.30% of filtered combined recorded line value. |
| BI05 | Monthly sales variation | November 2011 recorded £1,409,671.81, the highest monthly value under the reconciled dashboard measure. |
| BI06 | Cohort activity | Month 2 and Month 3 activity varies across the ten comparable cohorts. |
| BI07 | Monthly customer activity | Returning customers represented 80.55% of active customers in November 2011. |

Supporting files:

- [Structured business insights register](reports/business_insights.csv)
- [Detailed business insights and recommendations](reports/business_insights_and_recommendations.md)
- [Business insights validation script](python/validate_business_insights_register.py)

Recommendations focus on investigating second-purchase behaviour, monitoring customer value concentration, understanding geographic exposure and decomposing monthly sales changes.

These recommendations are evidence-informed proposals, not proven interventions. Their effectiveness would need to be tested using further analysis or controlled experiments.

All seven insights include limitations to distinguish observed evidence from hypotheses and avoid unsupported claims about profitability, customer lifetime value or causation.

## 6. Power BI Report

**Report file:** [Retail Sales and Customer Analytics.pbix](powerbi/Retail_Sales_and_Customer_Analytics.pbix)

The report contains three analytical pages.

### Page 1 — Executive Overview

Provides a high-level view of retail performance.

Includes:

- Combined recorded line value KPI.
- Distinct invoice KPI.
- Identifiable customer KPI.
- Monthly combined recorded line value trend.
- Country contribution.
- Top 10 markets.
- Purchase frequency distribution.
- Monthly active customers: new versus returning.

The monthly trend and global recorded-value KPI use consistent duplicate and stock-code exclusion rules.

#### Report screenshot

![Executive Overview](screenshots/executive_overview.png)

### Page 2 — Customer Behaviour

Focuses on repeat purchasing, customer value and cohort activity.

Includes:

- Time to second purchase.
- Average recorded value per customer: one-time versus repeat.
- Share of recorded value by customer segment.
- Customer cohort retention heatmap.
- Month 2 versus Month 3 retention by cohort.

#### Report screenshot

![Customer Behaviour](screenshots/customer_behaviour.png)

### Page 3 — Customer Activity

Focuses on changes in the active customer base.

Includes:

- Returning-customer share by month.
- Monthly active customers: new versus returning.

#### Report screenshot

![Customer Activity](screenshots/customer_activity.png)

The report uses separate analytical summary tables for different purposes. These tables should not be connected through arbitrary relationships simply because they contain similarly named month or customer fields.

## 7. Reproducibility

The project uses Python for profiling, preparation and exports, and DuckDB for SQL analysis.

### Environment used

- Python 3.13.1
- pandas 3.0.6
- openpyxl 3.1.5
- DuckDB 2.0.0

### 7.1 Set up the environment

Run from the project root:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install pandas openpyxl duckdb pyarrow
```

Download the original Online Retail dataset from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online+retail) and place it at:

```text
data/raw/Online Retail.xlsx
```

### 7.2 Profile, validate and prepare the data

```powershell
python python/profile_data.py
python python/validate_data.py
python python/prepare_data.py
```

### 7.3 Generate analytical exports

```powershell
python python/export_analysis.py
python python/export_purchase_frequency.py
python python/export_monthly_sales.py
```

The monthly export uses the reconciled transaction filters and writes:

```text
data/processed/analysis_exports/monthly_sales_summary.csv
```

### 7.4 Validate the business insights register

Run the validation script from the project root:

```powershell
python python/validate_business_insights_register.py
```

The script checks:

- Required CSV columns and the presence of all seven unique insight IDs.
- Existence of the SQL files referenced by each insight.
- Consistency of the BI05 monthly sales references.
- Presence of key analytical limitations in the evidence register.
- Required sections and supporting evidence in the Markdown report.

The validation script checks documentation structure and references. It does not independently recalculate every analytical result.

### 7.5 SQL analysis

The `sql/` directory contains 25 queries covering profiling, monthly trends, transaction types, data-quality flags, product and country analysis, purchase frequency, customer value, customer activity and cohort analysis.

Three queries are particularly important for dashboard reconciliation:

- `02_monthly_sales.sql` preserves the all-source-row monthly calculation.
- `24_monthly_filtered_sales.sql` calculates the reconciled monthly dashboard measure.
- `25_monthly_filtered_invoice_metrics.sql` calculates invoice volume and average recorded value per invoice using the same monthly filters.

The processed Parquet dataset is the common analytical source for the SQL workflow.

Keep the original raw dataset unchanged so that the preparation and analytical results can be reproduced.

## 8. Limitations and Future Improvements

### Current limitations

- No product cost or margin data is available.
- Recorded line value cannot be interpreted as profit or audited revenue.
- CustomerIDs are missing for approximately one quarter of the original records.
- The observation period is approximately one year and includes partial December months.
- The dataset does not establish customer acquisition costs or marketing attribution.
- Customer cohort retention is based on observed monthly activity, not continuous engagement.
- Some non-merchandise stock codes may require further investigation.
- The dashboard contains descriptive analysis, not causal inference.

### Potential future improvements

- Conduct sensitivity analysis using alternative transaction exclusion rules.
- Investigate non-merchandise stock codes more comprehensively.
- Examine product-level cancellation and return rates.
- Develop customer segmentation using recency, frequency and monetary (RFM) metrics.
- Investigate seasonality using comparable periods.
- Extend automated validation to cover analytical exports and cross-tool metric reconciliation.
- Improve dashboard usability and report navigation.
- Develop recommendations supported by further analysis and, where possible, cost and margin data.

## 9. Skills Demonstrated

This project demonstrates practical experience with:

- Profiling transactional datasets and quantifying data-quality issues.
- Building a reproducible Python data-preparation pipeline.
- Using SQL for aggregations, ranking, reconciliation and cohort analysis.
- Analysing purchase frequency and repeat-purchase behaviour.
- Measuring customer value distribution and concentration.
- Validating results across Python, SQL and Power BI.
- Designing multi-page Power BI reports.
- Documenting metric definitions, assumptions and analytical limitations.
- Using Git and GitHub to manage an analytics project.

---

**Interpretation principle:** All findings are descriptive evidence from the analysed dataset and selected transaction filters. Recorded line value must not be described as audited revenue, profit, margin or customer lifetime value.