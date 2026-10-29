
-- Inspect every source row for stock code 23843.
-- Diagnostic only: no rows are changed or excluded.

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    IsExactDuplicate,
    IsCancellationCoded
FROM read_parquet(
    'data/processed/online_retail_flagged.parquet'
)
WHERE StockCode = '23843'
ORDER BY InvoiceDate;
