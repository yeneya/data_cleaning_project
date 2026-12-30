# Cafe Sales: SQL Data Cleaning and Analysis

I cleaned a messy cafe sales dataset (10,000 rows) with SQL in SQLite, validated the result, and used the clean data to answer business questions.

## Data
- Source: Kaggle, "Cafe Sales - Dirty Data for Cleaning Training"
- Columns: transaction ID, item, quantity, price per unit, total spent, payment method, location, transaction date
- Period: 1 Jan 2023 to 31 Dec 2023

## Approach
1. Loaded the CSV into SQLite as `cafe_raw` (never edited).
2. Made a working copy, `cafe_clean`, and cleaned that.
3. Profiled each column to find bad values.
4. Fixed the problems with `UPDATE` queries.
5. Validated the fixes.
6. Analysed the clean data.

## Problems found
Missing or placeholder values (NULL, ERROR, UNKNOWN) before and after cleaning:

| Column | Before | After |
|---|---|---|
| Item | 969 | 969 |
| Quantity | 479 | 479 |
| Price Per Unit | 533 | 533 |
| Total Spent | 502 | 40 |
| Payment Method | 3,178 | 3,178 |
| Location | 3,961 | 3,961 |
| Transaction Date | 460 | 460 |

After cleaning, the remaining values are true NULLs (missing), not `ERROR` or `UNKNOWN` text.

## What I did
- Replaced the placeholders `ERROR` and `UNKNOWN` with `NULL`, so every missing value looks the same (0 placeholders left).
- Recovered 462 missing totals by calculating Quantity × Price Per Unit (502 missing before, 40 after).
- Validated the result: row counts match, all dates are real calendar dates in YYYY-MM-DD format, all totals equal Quantity × Price, and there are 0 duplicate Transaction IDs.
- Left other missing values as NULL instead of guessing them, and excluded them from totals.

## Business questions answered
1. Which items generate the most known revenue?
2. Which items are sold most often?
3. How do customers prefer to pay?
4. How much known revenue does each location generate?
5. How much known revenue was recorded on each date?

## Key findings
- **Salad** earns the most known revenue (17,320), ahead of Sandwich (13,664) and Smoothie (13,320). Cookie and Tea earn the least.
- **Juice** (1,171 transactions) and **Coffee** (1,165) sell most often, but Coffee brings in only 7,062, so it is low-value per sale.
- Payment methods are used almost equally: Digital Wallet 33.6%, Credit Card 33.3%, Cash 33.1%.
- **In-store** (27,127) earns about 2% more than **Takeaway** (26,487.50).
- Known revenue is 88,952 across 9,960 transactions.

## Files
- `cafe.db`: the database, with `cafe_raw` (original) and `cafe_clean` (cleaned)
- `01_data_profiling.sql`: finds the problems
- `02_data_cleaning.sql`: fixes them
- `03_data_validation.sql`: checks the fixes worked
- `04_data_analysis.sql`: answers the business questions
- `dirty_cafe_sales.csv`: the original data

## How to run it
Open `cafe.db` in DB Browser for SQLite (or any SQLite tool) and run the queries in the numbered files. `02_data_cleaning.sql` creates `cafe_clean`, so skip its first step if the table already exists.

## Skills used
SELECT, WHERE, GROUP BY, HAVING, COUNT, SUM, ROUND, UPDATE, IN, IS NULL, UNION ALL, subqueries, GLOB, CREATE TABLE AS

## Limitations
- Location and payment results exclude rows with missing values (about 40% of rows for location), so they describe the known part of the data only.
- Item popularity counts transactions, not quantities sold.
- Total Spent is stored as text in SQLite. SUM still works, but converting it to a number would be cleaner.
