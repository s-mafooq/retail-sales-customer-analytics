# Business Insights and Recommendations



## 1. Executive Summary



This analysis examines retail transaction records from December 2010 to December 2011 using the UCI Online Retail dataset. It focuses on sales performance, customer purchasing behaviour, repeat purchasing, customer value concentration, geographic distribution and cohort activity.



The analysis identifies several areas that warrant further investigation:



- Repeat purchasers account for a substantially larger share of recorded customer value than one-time purchasers.

- A relatively small proportion of customers accounts for a large share of recorded value.

- The UK dominates the recorded geographic sales distribution.

- November 2011 has the highest monthly recorded value in the analysed period.

- Customer repeat-purchase timing and cohort activity vary across the observation period.



These findings are descriptive. They do not establish causation, profitability or the commercial effectiveness of any proposed intervention.



## 2. Methodology and Metric Definitions



The analysis uses the original transaction-level dataset and a prepared Parquet version containing data-quality flags.



For the reconciled dashboard sales measure, the analysis:



- Excludes later occurrences of exact duplicate rows.

- Excludes stock codes `DOT`, `POST` and `M` from ordinary merchandise analysis.

- Retains cancellation-coded invoices and negative quantities.

- Calculates recorded line value as quantity multiplied by unit price.



Customer behaviour analysis applies additional filters:



- CustomerID must be present.

- Cancellation-coded rows are excluded.

- Quantity and UnitPrice must both be positive.

- Exact duplicate occurrences and the three excluded stock codes are removed.



A customer is classified as a repeat purchaser when they have more than one qualifying invoice in the observed dataset.



A cohort is defined by the month of a customer's first observed qualifying purchase. This is not necessarily the customer's first-ever purchase.



## 3. Business Insights



### BI01 — Second-Purchase Conversion



**Evidence**



- 1,505 customers made one qualifying purchase.

- 2,830 customers made more than one qualifying purchase.

- Among the 2,830 observed repeat purchasers, 33.57% made their second purchase within 30 days, 55.16% within 60 days and 67.56% within 90 days.

- The average time to the second purchase among observed repeat purchasers was 77.15 days; the median was 51 days.



**Interpretation**



The second purchase is a useful point for investigating customer engagement. However, the 30-, 60- and 90-day percentages use observed repeat purchasers as their denominator. They are not conversion rates among all first-time customers. Customers who did not make a second purchase during the dataset period are not included in those timing percentages.



**Recommendation**



Test a post-purchase engagement intervention, such as a product reminder or targeted follow-up. Use a randomised control group and compare second-purchase conversion within 30, 60 and 90 days.



**Success measures**



- Second-purchase conversion among eligible first-time customers.

- Time to second purchase.

- Incremental recorded value per eligible customer.



**Limitations**



The dataset is observational and does not establish that an engagement intervention would cause higher repeat purchasing. The 30-, 60- and 90-day percentages use the 2,830 observed repeat purchasers as their denominator, not all first-time purchasers. Customers without a second purchase during the observation period are excluded. Days are calculated using calendar-day boundaries, not exact elapsed 24-hour periods. Invoices with identical timestamps are ordered using InvoiceNo as a deterministic tie-break.



### BI02 — High-Value Customer Concentration



**Evidence**



- The top 10% of qualifying customers account for 61.43% of recorded customer value.

- The top 20% account for 74.61%.



**Interpretation**



Recorded customer value is concentrated among a relatively small group of customers. Losing a small number of high-value customers could therefore have a disproportionate effect on recorded sales.



**Recommendation**



Investigate the purchasing patterns of high-value customers. Consider differentiated retention activity, but test its incremental impact before scaling it.



**Success measures**



- Repeat-purchase rate among high-value customers.

- Recorded value retained from high-value customer segments.

- Customer inactivity and reactivation rates.



**Limitations**



Customer segments are based on ranked recorded value during the observed dataset period. Tied values are ordered using CustomerID. Recorded value does not establish customer profitability, lifetime value or future retention risk.


### BI03 — Customer Value Differences



**Evidence**



- One-time purchasers: 1,505 customers and £627,166.70 in recorded value.

- Repeat purchasers: 2,830 customers and £8,116,911.94 in recorded value.

- Repeat purchasers account for 92.83% of qualifying customer recorded value.

- Average recorded value per repeat purchaser is approximately 6.88 times that of a one-time purchaser.



**Interpretation**



Customers who purchase repeatedly contribute substantially more recorded value over the observation period. This is an association, not proof that repeat purchasing alone causes higher customer value. Repeat purchasers have more opportunities to transact.



**Recommendation**



Develop customer segmentation using recency, frequency and monetary value (RFM). Use the segments to investigate differences in engagement and purchasing patterns.



**Success measures**



- Customer distribution by RFM segment.

- Repeat-purchase rate by segment.

- Recorded value per customer by segment.

- Movement between customer segments over time.



**Limitations**



The comparison is descriptive and affected by the length of each customer's observation period. It does not establish customer lifetime value or profitability.



### BI04 — Geographic Sales Concentration



**Evidence**



- The UK accounts for 84.30% of reconciled recorded value.

- The Netherlands accounts for 2.97%.

- EIRE accounts for 2.77%.

- Germany accounts for 2.11%.

- France accounts for 1.91%.

- Australia accounts for 1.44%.



**Interpretation**



Recorded sales are heavily concentrated in the UK. Several other countries contribute smaller shares.



**Recommendation**



Investigate international markets using customer counts, repeat-purchase behaviour, average invoice value, product mix and fulfilment costs before making expansion decisions.



**Success measures**



- Recorded value by country.

- Identifiable customers by country.

- Repeat-purchase rate by country.

- Average recorded value per invoice by country.



**Limitations**



The dataset does not provide marketing costs, delivery costs, local operating costs or market potential. Recorded sales share alone is insufficient to determine market attractiveness.



### BI05 — Monthly Sales Variation



**Evidence**



November 2011 recorded £1,409,671.81, the highest monthly value under the reconciled dashboard measure, across 3,416 distinct invoices, with an average recorded value of £412.67 per invoice.



**Interpretation**



The increase in recorded value during November warrants further investigation.



**Recommendation**



Decompose monthly changes by invoice volume, average invoice value, customer activity and product contribution.



**Success measures**



- Monthly recorded line value.

- Invoice volume.

- Average recorded value per invoice.

- Monthly active customers.

- Product contribution to monthly recorded value.



**Limitations**



The dataset does not establish the cause of the November increase. December 2011 is partial, with records only through 9 December.



### BI06 — Cohort Retention Variation



**Evidence**



Across the cohorts with the relevant observation windows:



- Month 2 activity ranges from 14.82% to 36.50%.

- Month 3 activity ranges from 15.70% to 32.32%.



**Interpretation**



The proportion of customers active in later calendar months differs across acquisition cohorts. This variation warrants further investigation into acquisition timing, product mix and customer behaviour.



**Recommendation**



Monitor cohort activity over a consistent observation window and investigate differences between cohorts. Use additional data before attributing changes to marketing campaigns or product decisions.



**Success measures**



- Month 2 and Month 3 cohort activity.

- Later-month cohort activity.

- Cohort size and customer composition.



**Limitations**



Monthly activity measures whether a customer was active in a particular calendar month, not continuous retention. December 2010 is left-censored because customers may have purchased before the dataset began. Query 23 compares cohorts through September 2011 to provide a consistent three-month observation window. Cohort differences do not establish causal effects.



### BI07 — Monthly Returning-Customer Activity

**Interpretation**

Returning customers represented a larger share of monthly active customers later in the observed period. This does not, by itself, demonstrate that overall customer retention improved.
**Recommendation**



Monitor monthly active, new and returning customers together. Investigate whether changes are associated with customer acquisition, seasonality or changes in the active customer base.



**Success measures**



- Monthly active customers.

- Monthly new customers.

- Monthly returning customers.

- Returning-customer share.



**Limitations**

New customers are defined by their first observed qualifying purchase in the dataset, not necessarily their first-ever purchase. Returning customers are customers with a qualifying purchase in an earlier observed month who also purchase in the current month; this does not necessarily indicate reactivation. December 2011 is partial, and the observed pattern does not establish that retention improved.
## 4. Consolidated Recommendations



| Priority | Recommendation | Proposed measurement |

|---|---|---|

| 1 | Investigate second-purchase behaviour and test post-purchase engagement | 30-, 60- and 90-day second-purchase conversion |

| 2 | Segment customers using RFM and investigate high-value customer behaviour | Segment-level recorded value and repeat-purchase rate |

| 3 | Monitor monthly customer activity and cohort behaviour | Active, new and returning customers; Month 2 and Month 3 cohort activity |

| 4 | Decompose monthly sales changes | Invoice volume, average recorded value per invoice and product contribution |

| 5 | Investigate international market performance | Country-level customer activity, recorded value and fulfilment economics |



## 5. Measurement and Validation Principles



Future analysis should:



1\. Use consistent transaction filters when comparing metrics.

2\. State the denominator for every percentage.

3\. Distinguish observed customer activity from causal retention effects.

4\. Separate recorded sales value from revenue recognised under accounting rules and from profit.

5\. Account for incomplete observation windows when comparing cohorts.

6\. Validate proposed interventions using controlled experiments where practical.

7\. Record metric definitions and SQL source files so results can be reproduced.



## 6. Overall Conclusion



The analysis indicates that repeat purchasers and high-value customers account for a substantial share of recorded customer value. It also identifies geographic concentration, monthly sales variation and differences in customer activity across cohorts.



The strongest next analytical opportunities are to investigate second-purchase behaviour, develop customer segments and decompose monthly sales changes. These should be treated as testable business opportunities rather than proven causal explanations.



The findings are based on historical transaction records from December 2010 to December 2011. They should not be interpreted as a representation of current retail market conditions.



