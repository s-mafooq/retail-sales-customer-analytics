# Retail Sales & Customer Behaviour Analytics

An end-to-end retail analytics portfolio project using **Python, SQL,
Excel and Power BI**. The project examines transactional data, assesses
data quality, analyses customer purchasing behaviour and translates the
results into evidence-based business findings.

> **Analytical principle:** All findings are descriptive observations
> from the analysed dataset. Recorded line value is not audited revenue,
> profit, margin or customer lifetime value.

## Project at a glance

  -----------------------------------------------------------------------
  Area                                Details
  ----------------------------------- -----------------------------------
  Dataset                             UCI Online Retail

  Observation period                  1 December 2010 -- 9 December 2011

  Original records                    541,909 product-line records

  Original fields                     8

  Tools                               Python, pandas, DuckDB SQL, Excel,
                                      Power BI, Git

  Main outputs                        Prepared Parquet dataset, 25 SQL
                                      analyses, analytical CSV exports,
                                      three-page Power BI report,
                                      business insights register
  -----------------------------------------------------------------------

## 1. Project objective

Build a reproducible analytics workflow that transforms raw retail
transactions into a prepared analytical dataset, answers business
questions using SQL and communicates the findings through an interactive
Power BI report.

The analysis focuses on five areas:

1.  Data quality and transaction integrity.
2.  Monthly sales and invoice trends.
3.  Product and country-level performance.
4.  Customer purchasing frequency and repeat behaviour.
5.  Customer value distribution and cohort activity.

The emphasis is on transparent metric definitions, reproducible analysis
and careful interpretation---not presenting descriptive results as
causal business conclusions.

## 2. Dataset and technology

### Dataset

-   **Source:** [UCI Machine Learning Repository --- Online
    Retail](https://archive.ics.uci.edu/dataset/352/online+retail)
-   **Period:** 1 December 2010 to 9 December 2011.
-   **Original records:** 541,909.
-   **Original columns:** 8.
-   **Domain:** Online retail and e-commerce.

Each row represents a product line item. An invoice can contain multiple
rows, so row counts must not be treated as order or invoice counts.

### Technology stack

  -----------------------------------------------------------------------
  Technology                          Use in this project
  ----------------------------------- -----------------------------------
  Python                              Data profiling, validation,
                                      preparation and analytical exports

  pandas                              Data manipulation and reporting

  DuckDB SQL                          Aggregation, ranking,
                                      reconciliation and cohort analysis

  Excel                               Data-quality inspection and
                                      duplicate analysis

  Power BI                            Interactive dashboards and
                                      analytical visualisations

  Git and GitHub                      Version control and project
                                      documentation
  -----------------------------------------------------------------------

## 3. Repository structure

The tree below describes the project workspace. The raw source file and
generated data assets are local inputs/outputs and may be excluded from
Git by `.gitignore`.

``` text
retail-sales-analytics/
â”œâ”€â”€ data/
â”‚   â”œâ”€â”€ raw/
â”‚   â”‚   â””â”€â”€ Online Retail.xlsx
â”‚   â””â”€â”€ processed/
â”‚       â”œâ”€â”€ online_retail_flagged.parquet
â”‚       â””â”€â”€ analysis_exports/
â”‚           â”œâ”€â”€ monthly_sales_summary.csv
â”‚           â”œâ”€â”€ country_sales_summary.csv
â”‚           â”œâ”€â”€ purchase_frequency_summary.csv
â”‚           â”œâ”€â”€ customer_kpi_summary.csv
â”‚           â”œâ”€â”€ monthly_customer_activity.csv
â”‚           â”œâ”€â”€ second_purchase_time_bands.csv
â”‚           â”œâ”€â”€ customer_value_comparison.csv
â”‚           â”œâ”€â”€ customer_value_concentration.csv
â”‚           â”œâ”€â”€ customer_cohort_retention.csv
â”‚           â””â”€â”€ cohort_retention_comparison.csv
â”œâ”€â”€ python/
â”‚   â”œâ”€â”€ profile_data.py
â”‚   â”œâ”€â”€ validate_data.py
â”‚   â”œâ”€â”€ prepare_data.py
â”‚   â”œâ”€â”€ export_analysis.py
â”‚   â”œâ”€â”€ export_purchase_frequency.py
â”‚   â”œâ”€â”€ export_monthly_sales.py
â”‚   â””â”€â”€ validate_business_insights_register.py
â”œâ”€â”€ sql/
â”‚   â”œâ”€â”€ 01_profile_processed_data.sql
â”‚   â”œâ”€â”€ 02_monthly_sales.sql
â”‚   â”œâ”€â”€ 03_monthly_invoice_metrics.sql
â”‚   â”œâ”€â”€ 04_transaction_type_summary.sql
â”‚   â”œâ”€â”€ 05_data_quality_flag_summary.sql
â”‚   â”œâ”€â”€ 06_sales_metric_comparison.sql
â”‚   â”œâ”€â”€ 07_top_products.sql
â”‚   â”œâ”€â”€ 08_top_merchandise_products.sql
â”‚   â”œâ”€â”€ 09_investigate_stockcode_23843.sql
â”‚   â”œâ”€â”€ 10_product_cancellation_impact.sql
â”‚   â”œâ”€â”€ 11_net_recorded_product_value.sql
â”‚   â”œâ”€â”€ 12_country_sales.sql
â”‚   â”œâ”€â”€ 13_country_sales_share.sql
â”‚   â”œâ”€â”€ 14_repeat_purchase_analysis.sql
â”‚   â”œâ”€â”€ 15_purchase_frequency_distribution.sql
â”‚   â”œâ”€â”€ 16_customer_count_reconciliation.sql
â”‚   â”œâ”€â”€ 17_monthly_customer_activity.sql
â”‚   â”œâ”€â”€ 18_time_to_second_purchase.sql
â”‚   â”œâ”€â”€ 19_second_purchase_time_bands.sql
â”‚   â”œâ”€â”€ 20_customer_value_comparison.sql
â”‚   â”œâ”€â”€ 21_customer_value_concentration.sql
â”‚   â”œâ”€â”€ 22_customer_cohort_retention.sql
â”‚   â”œâ”€â”€ 23_cohort_retention_comparison.sql
â”‚   â”œâ”€â”€ 24_monthly_filtered_sales.sql
â”‚   â””â”€â”€ 25_monthly_filtered_invoice_metrics.sql
â”œâ”€â”€ reports/
â”‚   â”œâ”€â”€ missing_values_report.csv
â”‚   â”œâ”€â”€ data_quality_summary.csv
â”‚   â”œâ”€â”€ data_quality_decisions.csv
â”‚   â”œâ”€â”€ preparation_summary.csv
â”‚   â”œâ”€â”€ business_insights.csv
â”‚   â””â”€â”€ business_insights_and_recommendations.md
â”œâ”€â”€ powerbi/
â”‚   â””â”€â”€ Retail_Sales_and_Customer_Analytics.pbix
â”œâ”€â”€ README.md
â””â”€â”€ .gitignore
```

The original dataset is available from UCI. The preparation workflow
creates the processed Parquet dataset and the export scripts regenerate
the analytical CSV files. Generated data assets are not required to be
committed if they are excluded by `.gitignore`.

## 4. Data quality assessment

The original dataset was profiled before preparation. The preparation
pipeline retains the source records and adds flags for conditions
requiring investigation rather than silently deleting potentially
meaningful transactions.

### Initial profile

  Check                                                            Result
  ---------------------------------------------------- ------------------
  Original rows                                                   541,909
  Original columns                                                      8
  Exact duplicate occurrences beyond first instances                5,268
  Missing `CustomerID`                                   135,080 (24.93%)
  Missing `Description`                                             1,454
  Negative quantities                                              10,624
  Zero unit prices                                                  2,515
  Negative unit prices                                                  2
  C-prefixed invoice rows                                           9,288
  Distinct invoices                                                25,900
  Distinct identifiable customers                                   4,372

### Preparation and quality flags

The processed Parquet dataset retains all 541,909 source rows and the
eight original fields. It adds eight flags:

-   `IsExactDuplicate`
-   `HasMissingCustomerID`
-   `IsCancellationCoded`
-   `HasNegativeQuantity`
-   `HasZeroUnitPrice`
-   `HasNegativeUnitPrice`
-   `HasMissingDescription`
-   `NegativeQuantityWithoutCPrefix`

`IsExactDuplicate` flags later occurrences of an exact duplicate row;
the first occurrence is retained. The flag identifies repeated records
but does not, by itself, prove that a record should be excluded from
every analysis.

### Findings requiring explicit treatment

-   All 9,288 C-prefixed invoice rows have negative quantities.
-   A further 1,336 negative-quantity rows do not have a C-prefixed
    invoice number.
-   Missing `CustomerID` values affect 24.93% of source rows.
-   There are 2,515 zero-unit-price rows.
-   The two negative-unit-price records are bad-debt adjustments, each
    with a unit price of -Â£11,062.06.
-   Some stock codes represent postage, manual adjustments, discounts,
    samples or other non-standard transactions. These require
    investigation and explicit modelling decisions rather than automatic
    classification as merchandise.

### Transaction investigation: stock code `23843`

A transaction-level investigation identified a cancellation pair for
`PAPER CRAFT, LITTLE BIRDIE`:

-   Original transaction: 80,995 units at Â£2.08.
-   Matching cancellation: -80,995 units at Â£2.08.
-   Both transactions relate to the same customer.
-   The cancellation was recorded 12 minutes after the original
    transaction.
-   The two recorded line values offset each other.

This example demonstrates why a positive-quantity product ranking can
overstate recorded sales activity when cancellations and returns are
ignored.

## 5. Metric definitions and analytical populations

The project deliberately uses different analytical populations for
different questions. Their figures are not interchangeable. The filters
below should be read alongside each result.

### 5.1 All-source-row recorded line value

**Definition:** Sum of `Quantity Ã— UnitPrice` across every original
source row.

  Metric                                  Result
  ------------------------------ ---------------
  Rows                                   541,909
  Combined recorded line value     Â£9,747,747.93

This descriptive measure includes duplicate occurrences, cancellations,
returns, zero-price lines and unusual adjustments. It is not audited net
revenue.

### 5.2 Provisional positive-quantity measure

**Definition:** Sum of `Quantity Ã— UnitPrice` where quantity and unit
price are positive, excluding C-prefixed cancellation invoices and later
exact duplicate occurrences.

  Metric                          Result
  --------------------- ----------------
  Rows                           524,878
  Recorded line value     Â£10,642,110.80

This is a provisional analytical measure, not audited net revenue. It is
higher than the all-source-row total because negative adjustments and
cancellation-coded invoices are excluded. The result is sensitive to the
selected exclusion rules.

### 5.3 Dashboard combined recorded line value

The Executive Overview KPI and reconciled monthly sales chart use these
rules:

-   Exclude later exact duplicate occurrences.
-   Exclude stock codes `DOT`, `POST` and `M`.
-   Retain negative quantities so cancellation-coded values can offset
    positive values.
-   Calculate recorded line value as `Quantity Ã— UnitPrice`.

  Metric                                      Result
  ------------------------------ -------------------
  Retained line-item rows                    534,109
  Distinct invoices                           25,476
  Identifiable customers                       4,363
  Combined recorded line value     **Â£9,522,565.02**

This is a filtered combined recorded line value---not audited net
revenue, profit or margin. Excluding `DOT`, `POST` and `M` is an
explicit modelling decision; it does not prove that every remaining
stock code is a conventional merchandise product.

### 5.4 Customer-analysis population

Customer behaviour analysis applies a more restrictive transaction
filter:

-   Exclude later exact duplicate occurrences.
-   Exclude stock codes `DOT`, `POST` and `M`.
-   Require a non-null `CustomerID`.
-   Exclude cancellation-coded invoice rows.
-   Require positive quantity and positive unit price.

  Metric                                     Result
  ---------------------------------------- --------
  Global identifiable customers               4,363
  Customers with qualifying purchases         4,335
  Customers without qualifying purchases         28

The sum of country-level distinct customer counts is 4,371 because eight
customers appear in more than one country. The global distinct customer
count remains 4,363.

### 5.5 Customer-analysis value

Customer-level value is calculated from the qualifying customer-analysis
population and the recorded line value of its included transactions.

**Total qualifying customer value: Â£8,744,078.64.**

This differs from the Â£9,522,565.02 dashboard KPI because customer
analysis applies additional customer and transaction filters. These
figures answer different questions and should not be reconciled as if
they used the same population.

### 5.6 Monthly sales reconciliation

`02_monthly_sales.sql` calculates recorded line value across all source
rows and is retained for comparison and data-quality investigation.

The dashboard monthly trend uses `24_monthly_filtered_sales.sql`,
applying the same duplicate and stock-code exclusions as the dashboard
KPI. `25_monthly_filtered_invoice_metrics.sql` applies the same filters
and calculates distinct invoice volume and average recorded value per
invoice.

Both reconciled queries retain cancellation-coded rows and negative
quantities while excluding later exact duplicate occurrences and stock
codes `DOT`, `POST` and `M`.

The monthly query and its exported CSV contain 13 months and total
**Â£9,522,565.02**, matching the global dashboard KPI. Query 25 also
reconciles to the same total, with a difference of **Â£0.00**.

The average recorded value per invoice is calculated from this filtered
population, which still includes cancellation-coded rows and negative
quantities. It should not be described as a conventional clean average
order value.

### Other analytical limitations

-   The dataset contains no product cost data, so profit and gross
    margin cannot be calculated.
-   December 2010 and December 2011 are partial months.
-   December 2011 observations end on 9 December.
-   The data has not been reconciled against accounting records.
-   Missing `CustomerID` values limit customer-level analysis.
-   Distinct customer and invoice counts depend on aggregation level.
    Summing distinct counts across months or countries can double-count
    entities.

## 6. Business analysis and findings

### 6.1 Monthly sales

The reconciled dashboard measure excludes later exact duplicate
occurrences and stock codes `DOT`, `POST` and `M`, while retaining
negative quantities.

  Month              Combined recorded line value
  ---------------- ------------------------------
  December 2010                       Â£717,720.33
  January 2011                        Â£544,664.56
  February 2011                       Â£486,858.17
  March 2011                          Â£668,444.80
  April 2011                          Â£480,123.29
  May 2011                            Â£717,531.98
  June 2011                           Â£712,694.33
  July 2011                           Â£666,328.39
  August 2011                         Â£665,644.60
  September 2011                      Â£997,514.06
  October 2011                      Â£1,045,297.89
  November 2011                 **Â£1,409,671.81**
  December 2011                       Â£410,070.81

November 2011 is the highest recorded month under this measure. December
2011 is incomplete, with observations ending on 9 December, and should
not be compared directly with full calendar months. These are
descriptive findings; the analysis does not establish the causes of
monthly changes.

### 6.2 Country performance

The country summary contains 38 country or region categories. The
figures below use the dashboard's filtered combined recorded line value.

    Rank Country/region     Combined recorded line value    Share
  ------ ---------------- ------------------------------ --------
       1 United Kingdom                    Â£8,027,793.46   84.30%
       2 Netherlands                         Â£283,273.14    2.97%
       3 EIRE                                Â£264,120.51    2.77%
       4 Germany                             Â£200,619.66    2.11%
       5 France                              Â£182,262.60    1.91%
       6 Australia                           Â£136,922.50    1.44%

The UK accounts for approximately 84.3% of combined recorded line value
under the selected exclusions. This describes the analysed dataset; it
does not establish market profitability or the retailer's complete
geographic performance.

### 6.3 Product analysis

Product rankings were investigated using positive-quantity and net
recorded product-value approaches. High-value merchandise products
included:

-   REGENCY CAKESTAND 3 TIER.
-   PARTY BUNTING.
-   WHITE HANGING HEART T-LIGHT HOLDER.
-   JUMBO BAG RED RETROSPOT.
-   RABBIT NIGHT LIGHT.

The investigation of stock code `23843` showed how a large cancellation
can materially change the interpretation of positive transaction value.
Product value must not be confused with profitability because cost data
is unavailable.

### 6.4 Purchase frequency and repeat purchasing

Purchase frequency was calculated using the 4,335 qualifying
identifiable customers.

  Purchase frequency     Customers      Share
  -------------------- ----------- ----------
  1 invoice                  1,505     34.72%
  2--3 invoices              1,334     30.77%
  4--5 invoices                631     14.56%
  6--10 invoices               533     12.30%
  11+ invoices                 332      7.66%
  **Total**              **4,335**   **100%**

Key findings:

-   One-time purchasers: 1,505 (34.72%).
-   Repeat purchasers: 2,830 (65.28%).
-   Customers with six or more invoices: approximately 19.96%.

A repeat purchaser is a qualifying customer with more than one distinct
qualifying invoice. Repeat purchasing is an observed transaction
pattern, not proof of customer loyalty.

### 6.5 Monthly customer activity

The analysis distinguishes between:

-   **New customers:** customers whose first qualifying purchase
    observed in the dataset occurred in the current month.
-   **Returning customers:** customers whose first observed qualifying
    purchase occurred in an earlier month and who were active again in
    the current month.

  -----------------------------------------------------------------------
  Month               Active  New customers      Returning      Returning
                   customers                     customers          share
  ----------- -------------- -------------- -------------- --------------
  January                739            416            323         43.71%
  2011                                                     

  March 2011             973            452            521         53.55%

  June 2011              990            242            748         75.56%

  September            1,261            299            962         76.29%
  2011                                                     

  November         **1,661**            323          1,338         80.55%
  2011                                                     

  December               615             41            574         93.33%
  2011                                                     
  -----------------------------------------------------------------------

November 2011 has the highest observed active-customer count at 1,661.
Returning-customer share generally increased over the observed period,
although it fluctuated. December 2011 is incomplete; its 93.33%
returning share is not evidence of a sudden improvement.

"New customer" means first observed activity in the available dataset,
not necessarily the customer's first-ever purchase.

### 6.6 Time to second purchase

This analysis measures the time between a customer's first and second
qualifying purchases. A total of 2,830 customers had an observed second
qualifying purchase.

  -----------------------------------------------------------------------
  Time to second                      Customers  Share of observed repeat
  purchase                                                     purchasers
  ------------------- ------------------------- -------------------------
  0--7 days                                 407                    14.38%

  8--30 days                                543                    19.19%

  31--60 days                               611                    21.59%

  61--90 days                               351                    12.40%

  91--180 days                              602                    21.27%

  More than 180 days                        316                    11.17%
  -----------------------------------------------------------------------

-   33.57% of observed repeat purchasers made their second purchase
    within 30 days.
-   55.16% did so within 60 days.
-   67.56% did so within 90 days.
-   The largest individual time band was 31--60 days.

One-time purchasers who did not make a second qualifying purchase during
the observation period are excluded from this timing distribution. The
results describe timing among observed repeat purchasers, not the entire
customer population. Calendar-day boundaries are used; this is not
necessarily elapsed 24-hour timing.

### 6.7 One-time versus repeat customer value

  Metric                              One-time purchasers   Repeat purchasers
  --------------------------------- --------------------- -------------------
  Customers                                         1,505               2,830
  Customer share                                   34.72%              65.28%
  Total recorded value                        Â£627,166.70       Â£8,116,911.94
  Average recorded value/customer                 Â£416.72           Â£2,868.17
  Median recorded value/customer                  Â£255.91           Â£1,138.80
  Average invoices/customer                          1.00                5.98
  Median invoices/customer                              1                   4

Repeat purchasers account for 92.83% of qualifying recorded customer
value. Their average recorded value per customer is approximately 6.88
times that of one-time purchasers.

This is an association, not evidence that repeat purchasing causes
higher customer value. Repeat purchasers have more transactions through
which to generate recorded value. These figures are not customer
lifetime value or customer profitability.

### 6.8 Customer value concentration

Customers were ranked by qualifying recorded value and grouped into four
segments.

  Customer segment     Customers      Recorded value   Share of value
  ------------------ ----------- ------------------- ----------------
  Top 10%                    434       Â£5,371,248.95           61.43%
  Next 10%                   433       Â£1,152,565.03           13.18%
  Next 30%                 1,301       Â£1,534,952.47           17.55%
  Bottom 50%               2,167         Â£685,312.19            7.84%
  **Total**            **4,335**   **Â£8,744,078.64**         **100%**

The top 20% of customers account for 74.61% of qualifying recorded
value, while the bottom 50% account for 7.84%. This indicates a highly
concentrated distribution of recorded customer value. It does not
establish profitability, acquisition cost or customer loss risk.

### 6.9 Customer cohort activity

Customers were assigned to cohorts based on the month of their first
observed qualifying purchase. Retention measures the percentage of each
cohort active in a subsequent calendar month.

  Cohort             Cohort size   Month 2   Month 3
  ---------------- ------------- --------- ---------
  December 2010              885    36.50%    32.32%
  January 2011               416    21.88%    26.68%
  February 2011              380    18.68%    18.68%
  March 2011                 452    14.82%    25.22%
  April 2011                 300    21.00%    20.33%
  May 2011                   284    19.01%    17.25%
  June 2011                  242    17.36%    15.70%
  July 2011                  187    17.65%    20.32%
  August 2011                169    20.12%    24.26%
  September 2011             299    23.41%    30.10%

Methodological considerations:

-   The Month 2 versus Month 3 comparison includes ten cohorts with
    sufficient follow-up for both periods.
-   December 2010 is left-censored because the dataset begins that
    month; some customers may have purchased before the observation
    period.
-   December 2011 is partial, and later cohorts have fewer observable
    months.
-   Monthly cohort activity is not continuous retention. A customer can
    skip a month and return later, so the measure can increase in a
    subsequent month.
-   Differences should not be interpreted as consistent improvement or
    deterioration without further investigation.

All 4,335 qualifying customers were assigned to exactly one cohort.

### 6.10 Business insights and recommendations

Seven documented insights are maintained in a structured evidence
register. Each insight is linked to supporting SQL, quantitative
evidence, interpretation, recommendations, success measures and
limitations.

  -----------------------------------------------------------------------
  ID                      Business area           Main finding
  ----------------------- ----------------------- -----------------------
  BI01                    Second-purchase         33.57% of observed
                          behaviour               repeat purchasers made
                                                  a second purchase
                                                  within 30 days.

  BI02                    Customer value          The top 10% of
                          concentration           qualifying customers
                                                  account for 61.43% of
                                                  recorded customer
                                                  value.

  BI03                    One-time vs repeat      Repeat purchasers
                          purchasers              account for 92.83% of
                                                  qualifying recorded
                                                  customer value.

  BI04                    Geographic              The UK accounts for
                          concentration           84.30% of filtered
                                                  combined recorded line
                                                  value.

  BI05                    Monthly sales variation November 2011 recorded
                                                  Â£1,409,671.81, the
                                                  highest monthly value
                                                  under the reconciled
                                                  dashboard measure.

  BI06                    Cohort activity         Month 2 and Month 3
                                                  activity varies across
                                                  the ten comparable
                                                  cohorts.

  BI07                    Monthly customer        Returning customers
                          activity                represented 80.55% of
                                                  active customers in
                                                  November 2011.
  -----------------------------------------------------------------------

Supporting files:

-   [Structured business insights
    register](reports/business_insights.csv)
-   [Detailed business insights and
    recommendations](reports/business_insights_and_recommendations.md)
-   [Business insights validation
    script](python/validate_business_insights_register.py)

Recommendations focus on investigating second-purchase behaviour,
monitoring customer value concentration, understanding geographic
exposure and decomposing monthly sales changes. They are
evidence-informed proposals, not proven interventions. Their
effectiveness would need to be assessed through further analysis or
controlled experiments.

## 7. Power BI report

**Report file:**
[`powerbi/Retail_Sales_and_Customer_Analytics.pbix`](powerbi/Retail_Sales_and_Customer_Analytics.pbix)

The report contains three analytical pages.

### Page 1 --- Executive Overview

Provides a high-level view of retail performance:

-   Combined recorded line value KPI.
-   Distinct invoice KPI.
-   Identifiable customer KPI.
-   Monthly combined recorded line value trend.
-   Country contribution and top markets.
-   Purchase-frequency distribution.
-   Monthly active customers: new versus returning.

The monthly trend and global recorded-value KPI use consistent duplicate
and stock-code exclusion rules.

### Page 2 --- Customer Behaviour

Focuses on repeat purchasing, customer value and cohort activity:

-   Time to second purchase.
-   Average recorded value per customer: one-time versus repeat.
-   Share of recorded value by customer segment.
-   Customer cohort retention heatmap.
-   Month 2 versus Month 3 activity by cohort.

### Page 3 --- Customer Activity

Focuses on changes in the active customer base:

-   Returning-customer share by month.
-   Monthly active customers: new versus returning.

The report uses separate analytical summary tables for different
purposes. Tables should not be connected through arbitrary relationships
merely because they contain similarly named month or customer fields.

### Report screenshots

#### 1. Executive Overview

The main performance dashboard, showing recorded sales value, invoice volume, customer count, monthly trends, country contribution and purchase frequency.

![Executive Overview](screenshots/executive_overview.png)

#### 2. Customer Behaviour

Customer purchasing patterns, time to second purchase, customer value distribution and cohort retention.

![Customer Behaviour](screenshots/customer_behaviour.png)

#### 3. Customer Activity

Monthly active customers, distinguishing new and returning customers, alongside the returning-customer share trend.

![Customer Activity](screenshots/customer_activity.png)

## 8. Reproducibility

The workflow uses Python for profiling, preparation and exports, and
DuckDB for SQL analysis.

### Environment used

-   Python 3.13.1
-   pandas 3.0.6
-   openpyxl 3.1.5
-   DuckDB 2.0.0

### 8.1 Set up the environment

Run from the project root:

``` powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install pandas openpyxl duckdb pyarrow
```

Download the [UCI Online Retail
dataset](https://archive.ics.uci.edu/dataset/352/online+retail) and
place the Excel file at:

``` text
data/raw/Online Retail.xlsx
```

### 8.2 Profile, validate and prepare the data

``` powershell
python python/profile_data.py
python python/validate_data.py
python python/prepare_data.py
```

### 8.3 Generate analytical exports

``` powershell
python python/export_analysis.py
python python/export_purchase_frequency.py
python python/export_monthly_sales.py
```

The monthly export writes:

``` text
data/processed/analysis_exports/monthly_sales_summary.csv
```

### 8.4 Run the business insights register validation

``` powershell
python python/validate_business_insights_register.py
```

The validation script checks:

-   Required CSV columns and the presence of all seven unique insight
    IDs.
-   Existence of SQL files referenced by each insight.
-   Consistency of the BI05 monthly sales references.
-   Presence of key analytical limitations in the evidence register.
-   Required sections and supporting evidence in the Markdown report.

The script validates documentation structure and references. It does
**not** independently recalculate every analytical result.

### SQL analysis

The `sql/` directory contains 25 queries covering profiling, monthly
trends, transaction types, data-quality flags, product and country
analysis, purchase frequency, customer value, customer activity and
cohort analysis.

Two queries are particularly important for dashboard reconciliation:

-   `02_monthly_sales.sql` preserves the all-source-row monthly
    calculation.
-   `24_monthly_filtered_sales.sql` calculates the reconciled monthly
    dashboard measure.
-   `25_monthly_filtered_invoice_metrics.sql` calculates invoice volume
    and average recorded value per invoice using the same monthly
    filters.

The processed Parquet dataset is the common analytical source for the
SQL workflow. Keep the original raw dataset unchanged so the preparation
and analysis can be reproduced.

## 9. Limitations and future work

### Current limitations

-   No product cost or margin data is available; profit and gross margin
    cannot be calculated.
-   Recorded line value must not be interpreted as audited revenue.
-   CustomerIDs are missing for approximately one quarter of the
    original records.
-   The observation period is approximately one year and includes
    partial December months.
-   The dataset does not provide customer acquisition costs or marketing
    attribution.
-   Cohort retention is based on observed monthly activity, not
    continuous engagement.
-   Some non-merchandise stock codes may require further investigation.
-   The analysis is descriptive and does not establish causal
    relationships.

### Potential improvements

-   Conduct sensitivity analysis using alternative transaction-exclusion
    rules.
-   Investigate non-merchandise stock codes more comprehensively.
-   Examine product-level cancellation and return rates.
-   Develop customer segmentation using recency, frequency and monetary
    (RFM) metrics.
-   Investigate seasonality using comparable periods.
-   Extend automated validation to analytical exports and cross-tool
    metric reconciliation.
-   Publish dashboard screenshots and improve report navigation and
    presentation.
-   Develop recommendations using cost, margin and acquisition data
    where available.

## 10. Skills demonstrated

This project demonstrates practical application of:

-   Profiling transactional datasets and quantifying data-quality
    issues.
-   Building a reproducible Python data-preparation pipeline.
-   Using SQL for aggregation, ranking, reconciliation and cohort
    analysis.
-   Analysing purchase frequency and repeat-purchase behaviour.
-   Measuring customer value distribution and concentration.
-   Validating results across Python, SQL and Power BI.
-   Designing multi-page Power BI reports.
-   Documenting metric definitions, assumptions and analytical
    limitations.
-   Using Git and GitHub to manage an analytics project.

------------------------------------------------------------------------

**Interpretation principle:** Findings describe the analysed dataset and
selected transaction filters. Recorded line value is not audited
revenue, profit, margin or customer lifetime value.

