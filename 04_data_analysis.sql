-- ANALYSIS: CAFE SALES
-- These queries answer common business questions using cafe_clean.
-- Missing values are excluded from totals unless they are specifically being counted.

-- Question 1: Which items generate the most known revenue?
-- This shows both sales revenue and transaction count for each item.
SELECT Item,
       COUNT(*) AS transaction_count,
       SUM("Total Spent") AS known_revenue
FROM cafe_clean
WHERE Item IS NOT NULL
  AND "Total Spent" IS NOT NULL
GROUP BY Item
ORDER BY known_revenue DESC;


-- Question 2: Which items are sold most often?
-- This is a transaction-count analysis, not a quantity-based analysis.
SELECT Item,
       COUNT(*) AS transaction_count
FROM cafe_clean
WHERE Item IS NOT NULL
GROUP BY Item
ORDER BY transaction_count DESC;


-- Question 3: How do customers prefer to pay?
-- This shows the percentage of transactions using each payment method.
SELECT "Payment Method",
       COUNT(*) AS transaction_count,
       ROUND(
           100.0 * COUNT(*) /
           (SELECT COUNT(*)
            FROM cafe_clean
            WHERE "Payment Method" IS NOT NULL),
           2
       ) AS percentage
FROM cafe_clean
WHERE "Payment Method" IS NOT NULL
GROUP BY "Payment Method"
ORDER BY transaction_count DESC;


-- Question 4: How much known revenue does each location generate?
-- Missing locations are excluded because the location cannot be verified.
SELECT Location,
       COUNT(*) AS transaction_count,
       SUM("Total Spent") AS known_revenue
FROM cafe_clean
WHERE Location IS NOT NULL
  AND "Total Spent" IS NOT NULL
GROUP BY Location
ORDER BY known_revenue DESC;


-- Question 5: How much known revenue was recorded on each date?
-- This helps the client understand sales trends over time.
SELECT "Transaction Date",
       COUNT(*) AS transaction_count,
       SUM("Total Spent") AS known_revenue
FROM cafe_clean
WHERE "Transaction Date" IS NOT NULL
  AND "Total Spent" IS NOT NULL
GROUP BY "Transaction Date"
ORDER BY "Transaction Date";
