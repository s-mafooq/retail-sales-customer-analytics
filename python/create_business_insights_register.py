import csv
from pathlib import Path

output = Path("reports/business_insights.csv")

rows = [
    {
        "insight_id": "BI01",
        "business_insight": "Second-purchase conversion opportunity",
        "supporting_evidence": "1,505 one-time purchasers; 2,830 repeat purchasers; 33.57% of observed repeat purchasers made their second purchase within 30 days",
        "sql_sources": "14_repeat_purchase_analysis.sql; 15_purchase_frequency_distribution.sql; 18_time_to_second_purchase.sql; 19_second_purchase_time_bands.sql",
        "interpretation": "A substantial proportion of qualifying customers purchased only once, while observed repeat purchasers show varied time-to-second-purchase patterns.",
        "recommendation": "Test targeted post-purchase engagement for first-time purchasers.",
        "success_kpi": "30-day, 60-day and 90-day second-purchase conversion",
        "limitation": "The 30-day percentage uses observed repeat purchasers as its denominator, not all first-time purchasers. Some customers may return after the observation period."
    },
    {
        "insight_id": "BI02",
        "business_insight": "High-value customer retention",
        "supporting_evidence": "Top 10% of customers account for 61.43% of qualifying customer recorded value; top 20% account for 74.61%",
        "sql_sources": "21_customer_value_concentration.sql",
        "interpretation": "Recorded customer value is concentrated among a relatively small proportion of qualifying customers.",
        "recommendation": "Identify high-value customers and investigate targeted retention strategies.",
        "success_kpi": "High-value customer retention rate and recorded value retained",
        "limitation": "Recorded value does not establish customer profitability or lifetime value."
    },
    {
        "insight_id": "BI03",
        "business_insight": "Customer value segmentation",
        "supporting_evidence": "Repeat purchasers contribute 92.83% of qualifying customer recorded value; their average recorded value per customer is approximately 6.88 times that of one-time purchasers",
        "sql_sources": "20_customer_value_comparison.sql; 21_customer_value_concentration.sql",
        "interpretation": "Purchase frequency and customer value are important characteristics of the observed customer population.",
        "recommendation": "Develop an RFM segmentation model using recency, frequency and monetary value.",
        "success_kpi": "Repeat purchase rate, segment migration and recorded value by segment",
        "limitation": "The observed association does not establish that repeat purchasing causes higher customer value."
    },
    {
        "insight_id": "BI04",
        "business_insight": "International market concentration",
        "supporting_evidence": "United Kingdom accounts for 84.30% of dashboard combined recorded line value; Netherlands accounts for 2.97%",
        "sql_sources": "12_country_sales.sql; 13_country_sales_share.sql",
        "interpretation": "Recorded line value is heavily concentrated in the UK market.",
        "recommendation": "Investigate selected international markets before considering expansion.",
        "success_kpi": "International customer acquisition, repeat purchase rate and contribution margin",
        "limitation": "Recorded value alone does not establish market attractiveness or profitability."
    },
    {
        "insight_id": "BI05",
        "business_insight": "Monthly sales variation",
        "supporting_evidence": "November 2011 recorded £1,409,671.81, the highest monthly value under the reconciled dashboard measure",
        "sql_sources": "24_monthly_filtered_sales.sql; 03_monthly_invoice_metrics.sql",
        "interpretation": "The increase in recorded value during November warrants further investigation.",
        "recommendation": "Decompose monthly changes by invoice volume, average invoice value, customer activity and product contribution.",
        "success_kpi": "Monthly recorded line value, invoice volume and average recorded value per invoice",
        "limitation": "The dataset does not establish the cause of the November increase. December 2011 is partial."
    },
    {
        "insight_id": "BI06",
        "business_insight": "Customer cohort retention variation",
        "supporting_evidence": "Month 2 retention ranges from 14.82% to 36.50% across ten comparable cohorts",
        "sql_sources": "22_customer_cohort_retention.sql; 23_cohort_retention_comparison.sql",
        "interpretation": "Observed subsequent monthly activity varies between customer acquisition cohorts.",
        "recommendation": "Investigate cohort characteristics, acquisition timing, country and initial product preferences.",
        "success_kpi": "Month 2 and Month 3 cohort activity rates",
        "limitation": "Monthly activity is not continuous retention. Cohort differences do not establish causal effects."
    },
    {
        "insight_id": "BI07",
        "business_insight": "Customer activity and returning-customer share",
        "supporting_evidence": "Returning-customer share was 43.71% in January 2011 and 80.55% in November 2011",
        "sql_sources": "17_monthly_customer_activity.sql",
        "interpretation": "Returning customers represented a larger share of monthly active customers in later observed months.",
        "recommendation": "Monitor new and returning customer activity together and investigate the drivers of monthly changes.",
        "success_kpi": "Monthly active customers, new customers and returning-customer share",
        "limitation": "The pattern does not prove that retention improved. December 2011 is partial."
    }
]

fields = [
    "insight_id",
    "business_insight",
    "supporting_evidence",
    "sql_sources",
    "interpretation",
    "recommendation",
    "success_kpi",
    "limitation"
]

with output.open("w", newline="", encoding="utf-8-sig") as file:
    writer = csv.DictWriter(file, fieldnames=fields)
    writer.writeheader()
    writer.writerows(rows)

print(f"Created: {output.resolve()}")
print(f"Business insights recorded: {len(rows)}")
