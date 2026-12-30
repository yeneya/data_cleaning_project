-- DATA PROFILING: CAFE SALES
-- These read-only queries inspect the original cafe_raw table.
-- Cleaning updates are performed separately on cafe_clean.

-- Count the total number of transactions in the original dataset.
SELECT COUNT(*) AS total_rows
FROM cafe_raw;

-- Count each item value to identify common values and possible placeholders.
SELECT Item, COUNT(*) AS how_many
FROM cafe_raw
GROUP BY Item
ORDER BY how_many DESC;

-- Count payment method values to check for missing or inconsistent categories.
SELECT "Payment Method", COUNT(*) AS how_many
FROM cafe_raw
GROUP BY "Payment Method"
ORDER BY how_many DESC;

-- Count location values to check for missing or inconsistent categories.
SELECT Location, COUNT(*) AS how_many
FROM cafe_raw
GROUP BY Location
ORDER BY how_many DESC;

-- Count quantity values to identify valid values and possible placeholders.
SELECT Quantity, COUNT(*) AS how_many
FROM cafe_raw
GROUP BY Quantity
ORDER BY how_many DESC;

-- Count rows with missing or placeholder values in each selected column.
-- ERROR and UNKNOWN are treated as placeholders for this data-quality check.
SELECT
  SUM(Item IS NULL OR Item IN ('ERROR', 'UNKNOWN')) AS item_bad,
  SUM(Quantity IS NULL OR Quantity IN ('ERROR', 'UNKNOWN')) AS quantity_bad,
  SUM("Price Per Unit" IS NULL OR "Price Per Unit" IN ('ERROR', 'UNKNOWN')) AS price_bad,
  SUM("Total Spent" IS NULL OR "Total Spent" IN ('ERROR', 'UNKNOWN')) AS total_bad,
  SUM("Payment Method" IS NULL OR "Payment Method" IN ('ERROR', 'UNKNOWN')) AS payment_bad,
  SUM(Location IS NULL OR Location IN ('ERROR', 'UNKNOWN')) AS location_bad,
  SUM("Transaction Date" IS NULL OR "Transaction Date" IN ('ERROR', 'UNKNOWN')) AS date_bad
FROM cafe_raw;

-- FINDING: Location contains NULL (3,265), ERROR (358), and UNKNOWN (338).
-- The observed valid location categories are Takeaway (3,022) and In-store (3,017).