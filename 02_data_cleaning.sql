-- DATA CLEANING: CAFE SALES
-- Keep cafe_raw unchanged; all cleaning is performed on cafe_clean.
-- This script assumes cafe_clean has not already been created.

-- Step 1: Create a working copy of the original data.
CREATE TABLE cafe_clean AS
SELECT *
FROM cafe_raw;

-- Step 2: Replace placeholder values with NULL in Quantity.
-- NULL represents a value that is unavailable or unusable.
UPDATE cafe_clean
SET Quantity = NULL
WHERE Quantity IN ('ERROR', 'UNKNOWN');

-- Step 3: Replace placeholder values with NULL in Price Per Unit.
UPDATE cafe_clean
SET "Price Per Unit" = NULL
WHERE "Price Per Unit" IN ('ERROR', 'UNKNOWN');

-- Step 4: Replace placeholder values with NULL in Total Spent.
UPDATE cafe_clean
SET "Total Spent" = NULL
WHERE "Total Spent" IN ('ERROR', 'UNKNOWN');

-- Step 5: Replace placeholder values with NULL in Item.
UPDATE cafe_clean
SET Item = NULL
WHERE Item IN ('ERROR', 'UNKNOWN');

-- Step 6: Replace placeholder values with NULL in Payment Method.
UPDATE cafe_clean
SET "Payment Method" = NULL
WHERE "Payment Method" IN ('ERROR', 'UNKNOWN');

-- Step 7: Replace placeholder values with NULL in Location.
UPDATE cafe_clean
SET Location = NULL
WHERE Location IN ('ERROR', 'UNKNOWN');

-- Step 8: Replace placeholder values with NULL in Transaction Date.
UPDATE cafe_clean
SET "Transaction Date" = NULL
WHERE "Transaction Date" IN ('ERROR', 'UNKNOWN');

-- Step 9: Calculate missing totals where both quantity and unit price are available.
-- Rows without either value remain NULL because their total cannot be calculated.
UPDATE cafe_clean
SET "Total Spent" = Quantity * "Price Per Unit"
WHERE "Total Spent" IS NULL
  AND Quantity IS NOT NULL
  AND "Price Per Unit" IS NOT NULL;

-- Step 10: Check whether any ERROR or UNKNOWN placeholders remain.
-- A result of zero for each column means those placeholders were normalized.
SELECT
  SUM(Item IN ('ERROR', 'UNKNOWN')) AS item_placeholders_remaining,
  SUM(Quantity IN ('ERROR', 'UNKNOWN')) AS quantity_placeholders_remaining,
  SUM("Price Per Unit" IN ('ERROR', 'UNKNOWN')) AS price_placeholders_remaining,
  SUM("Total Spent" IN ('ERROR', 'UNKNOWN')) AS total_placeholders_remaining,
  SUM("Payment Method" IN ('ERROR', 'UNKNOWN')) AS payment_placeholders_remaining,
  SUM(Location IN ('ERROR', 'UNKNOWN')) AS location_placeholders_remaining,
  SUM("Transaction Date" IN ('ERROR', 'UNKNOWN')) AS date_placeholders_remaining
FROM cafe_clean;

-- Step 11: Check that recorded totals match quantity multiplied by unit price.
-- Any returned rows need investigation; this query does not change data.
SELECT "Transaction ID",
       Quantity,
       "Price Per Unit",
       "Total Spent"
FROM cafe_clean
WHERE Quantity IS NOT NULL
  AND "Price Per Unit" IS NOT NULL
  AND "Total Spent" IS NOT NULL
  AND ROUND("Total Spent", 2) <> ROUND(Quantity * "Price Per Unit", 2);