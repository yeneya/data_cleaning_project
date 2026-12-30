# Cafe Sales: SQL Data Cleaning and Analysis

I cleaned a messy cafe sales dataset (10,000 rows) with SQL in SQLite, then used it to answer business questions.

## Data
- Source: Kaggle, "Cafe Sales - Dirty Data for Cleaning Training"
- Columns: transaction ID, item, quantity, price per unit, total spent, payment method, location, transaction date

## Approach
1. Loaded the CSV into SQLite as `cafe_raw` (never edited).
2. Made a working copy, `cafe_clean`, and cleaned that.
3. Profiled each column to find bad values.
4. Fixed the problems with `UPDATE` queries.
5. Validated the fixes.
6. Analysed the clean data.

## Problems found
| Column | Bad values (NULL, ERROR, UNKNOWN) |
|---|---|
| Item | 969 |
| Quantity | 479 |
| Price Per Unit | 533 |
| Total Spent | 503 |
| Payment Method | 3,178 |
| Location | 3,961 |

## What I did
- Replaced the placeholder values `ERROR` and `UNKNOWN` with `NULL`, so every missing value looks the same.
- Checked each column before and after the change.
- Kept missing totals out of revenue and counted them separately, so revenue is not overstated.

## Files
- `cafe.db`: the database, with `cafe_raw` (original) and `cafe_clean` (cleaned)
- `01_data_profiling.sql`: finds the problems
- `02_data_cleaning.sql`: fixes them
- `03_data_validation.sql`: checks the fixes worked
- `04_data_analysis.sql`: answers business questions
- `dirty_cafe_sales.csv`: the original data

## Skills used
SELECT, GROUP BY, COUNT, SUM, UPDATE, IN, IS NULL, CREATE TABLE AS

## Key findings
- (Add 2 or 3 results from `04_data_analysis.sql`, for example the item with the highest revenue.)
