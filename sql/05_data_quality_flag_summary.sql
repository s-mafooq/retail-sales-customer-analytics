
-- Independent data-quality flag counts.
-- Counts can overlap; do not add them together.

SELECT 'Exact duplicate' AS flag,
       COUNT(*) AS flagged_rows
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE IsExactDuplicate

UNION ALL

SELECT 'Missing CustomerID',
       COUNT(*)
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE HasMissingCustomerID

UNION ALL

SELECT 'Cancellation-coded',
       COUNT(*)
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE IsCancellationCoded

UNION ALL

SELECT 'Negative quantity',
       COUNT(*)
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE HasNegativeQuantity

UNION ALL

SELECT 'Zero unit price',
       COUNT(*)
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE HasZeroUnitPrice

UNION ALL

SELECT 'Negative unit price',
       COUNT(*)
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE HasNegativeUnitPrice

UNION ALL

SELECT 'Missing description',
       COUNT(*)
FROM read_parquet('data/processed/online_retail_flagged.parquet')
WHERE HasMissingDescription

ORDER BY flag;
