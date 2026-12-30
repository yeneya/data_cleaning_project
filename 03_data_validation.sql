-- VALIDATION 1: Compare row counts to confirm cleaning kept every row.
SELECT 'cafe_raw' AS table_name, COUNT(*) AS total_rows
FROM cafe_raw
UNION ALL
SELECT 'cafe_clean', COUNT(*)
FROM cafe_clean;


-- VALIDATION 2: Count NULL values and check that no ERROR or UNKNOWN
-- placeholders remain in each cleaned column.
SELECT 'Item' AS column_name,
       SUM(Item IS NULL) AS null_rows,
       COALESCE(SUM(Item IN ('ERROR', 'UNKNOWN')), 0) AS placeholders_remaining
FROM cafe_clean
UNION ALL
SELECT 'Quantity', SUM(Quantity IS NULL),
       COALESCE(SUM(Quantity IN ('ERROR', 'UNKNOWN')), 0)
FROM cafe_clean
UNION ALL
SELECT 'Price Per Unit', SUM("Price Per Unit" IS NULL),
       COALESCE(SUM("Price Per Unit" IN ('ERROR', 'UNKNOWN')), 0)
FROM cafe_clean
UNION ALL
SELECT 'Total Spent', SUM("Total Spent" IS NULL),
       COALESCE(SUM("Total Spent" IN ('ERROR', 'UNKNOWN')), 0)
FROM cafe_clean
UNION ALL
SELECT 'Payment Method', SUM("Payment Method" IS NULL),
       COALESCE(SUM("Payment Method" IN ('ERROR', 'UNKNOWN')), 0)
FROM cafe_clean
UNION ALL
SELECT 'Location', SUM(Location IS NULL),
       COALESCE(SUM(Location IN ('ERROR', 'UNKNOWN')), 0)
FROM cafe_clean
UNION ALL
SELECT 'Transaction Date', SUM("Transaction Date" IS NULL),
       COALESCE(SUM("Transaction Date" IN ('ERROR', 'UNKNOWN')), 0)
FROM cafe_clean;


-- VALIDATION 3: List each non-missing item category and its frequency.
SELECT Item, COUNT(*) AS how_many
FROM cafe_clean
WHERE Item IS NOT NULL
GROUP BY Item
ORDER BY Item;


-- VALIDATION 4: List each non-missing payment method and its frequency.
SELECT "Payment Method", COUNT(*) AS how_many
FROM cafe_clean
WHERE "Payment Method" IS NOT NULL
GROUP BY "Payment Method"
ORDER BY "Payment Method";


-- VALIDATION 5: List each non-missing location and its frequency.
SELECT Location, COUNT(*) AS how_many
FROM cafe_clean
WHERE Location IS NOT NULL
GROUP BY Location
ORDER BY Location;


-- VALIDATION 6: Count each quantity value, including NULL.
SELECT Quantity, COUNT(*) AS how_many
FROM cafe_clean
GROUP BY Quantity
ORDER BY Quantity;


-- VALIDATION 7: Count each price value, including NULL.
SELECT "Price Per Unit", COUNT(*) AS how_many
FROM cafe_clean
GROUP BY "Price Per Unit"
ORDER BY "Price Per Unit";


-- VALIDATION 8: Count each non-missing transaction date.
SELECT "Transaction Date", COUNT(*) AS how_many
FROM cafe_clean
WHERE "Transaction Date" IS NOT NULL
GROUP BY "Transaction Date"
ORDER BY "Transaction Date";


-- VALIDATION 9: Count non-missing dates that don't match YYYY-MM-DD format.
SELECT COUNT(*) AS dates_with_unexpected_format
FROM cafe_clean
WHERE "Transaction Date" IS NOT NULL
  AND "Transaction Date" NOT GLOB
      '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]';


-- VALIDATION 10: Find dates that are invalid calendar dates.
SELECT "Transaction Date"
FROM cafe_clean
WHERE "Transaction Date" IS NOT NULL
  AND (
    date("Transaction Date", '+0 days') IS NULL
    OR date("Transaction Date", '+0 days') <> "Transaction Date"
  )
GROUP BY "Transaction Date";


-- VALIDATION 11: Find complete rows where Total Spent differs from
-- Quantity multiplied by Price Per Unit. Any returned rows need review.
SELECT "Transaction ID",
       Quantity,
       "Price Per Unit",
       "Total Spent",
       ROUND(Quantity * "Price Per Unit", 2) AS expected_total
FROM cafe_clean
WHERE Quantity IS NOT NULL
  AND "Price Per Unit" IS NOT NULL
  AND "Total Spent" IS NOT NULL
  AND ROUND("Total Spent", 2) <> ROUND(Quantity * "Price Per Unit", 2);