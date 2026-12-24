-- SQL subqueries and CTEs practice (24 Dec 2026)

DROP TABLE IF EXISTS bills;  -- so the file can be re-run
CREATE TABLE bills (name TEXT, amount INT);

INSERT INTO bills VALUES
('Ravi', 250), ('Anu', 400), ('Ravi', 150),
('Sita', 300), ('Anu', 100);

-- 1. Bills bigger than the average bill
SELECT * FROM bills
WHERE amount > (SELECT AVG(amount) FROM bills);
-- Output:
--   name | amount
--   Ravi |    250
--   Anu  |    400
--   Sita |    300

-- 2. Bills smaller than the average bill
SELECT * FROM bills
WHERE amount < (SELECT AVG(amount) FROM bills);
-- Output:
--   name | amount
--   Ravi |    150
--   Anu  |    100

-- 3. Biggest bill
SELECT * FROM bills
WHERE amount = (SELECT MAX(amount) FROM bills);
-- Output:
--   name | amount
--   Anu  |    400

-- 4. Customers with total above 350 (subquery in FROM)
SELECT name, total
FROM (
    SELECT name, SUM(amount) AS total
    FROM bills
    GROUP BY name
) AS customer_totals
WHERE total > 350;
-- Output:
--   name | total
--   Ravi |   400
--   Anu  |   500

-- 5. Average of the customer totals
SELECT AVG(total) AS average
FROM (
    SELECT name, SUM(amount) AS total
    FROM bills
    GROUP BY name
) AS customer_totals;
-- Output:
--   average
--   400.0000000000000000

-- 6. Average bill for each customer (no subquery needed)
SELECT name, AVG(amount) AS average
FROM bills
GROUP BY name;
-- Output:
--   name | average
--   Ravi | 200.0000000000000000
--   Anu  | 250.0000000000000000
--   Sita | 300.0000000000000000

-- 7. Highest customer total
SELECT MAX(total) AS highest_total
FROM (
    SELECT name, SUM(amount) AS total
    FROM bills
    GROUP BY name
) AS customer_totals;
-- Output:
--   highest_total
--   500

-- 8. Customers with total above 350 (CTE)
WITH customer_totals AS (
    SELECT name, SUM(amount) AS total
    FROM bills
    GROUP BY name
)
SELECT name, total
FROM customer_totals
WHERE total > 350;
-- Output:
--   name | total
--   Ravi |   400
--   Anu  |   500

-- 9. Customers above the average total (CTE + subquery)
WITH customer_totals AS (
    SELECT name, SUM(amount) AS total
    FROM bills
    GROUP BY name
)
SELECT name, total
FROM customer_totals
WHERE total > (SELECT AVG(total) FROM customer_totals);
-- Output:
--   name | total
--   Anu  |   500
