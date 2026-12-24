-- Mixed practice: joins, WHERE, GROUP BY, HAVING (24 Dec 2026)
-- Uses the tables from keys.sql, so run that file first.

-- 1. Customers with more than one bill
SELECT customers.name, COUNT(bills.bill_id) AS bill_count
FROM customers
JOIN bills ON customers.customer_id = bills.customer_id
GROUP BY customers.customer_id, customers.name
HAVING COUNT(bills.bill_id) > 1
ORDER BY customers.name;
-- Output:
--   name | bill_count
--   Anu  |          2
--   Ravi |          2

-- 2. Totals above 300, counting only bills of 150 or more
SELECT customers.name, SUM(bills.amount) AS total
FROM customers
JOIN bills ON customers.customer_id = bills.customer_id
WHERE bills.amount >= 150
GROUP BY customers.customer_id, customers.name
HAVING SUM(bills.amount) > 300
ORDER BY total DESC, customers.name;
-- Output:
--   name | total
--   Anu  |   400
--   Ravi |   400

-- 3. Customers whose biggest bill is 300 or more
SELECT customers.name, COUNT(bills.bill_id) AS bill_count,
       MAX(bills.amount) AS biggest_bill
FROM customers
JOIN bills ON customers.customer_id = bills.customer_id
GROUP BY customers.customer_id, customers.name
HAVING MAX(bills.amount) >= 300
ORDER BY customers.name;
-- Output:
--   name | bill_count | biggest_bill
--   Anu  |          2 |          400
--   Sita |          1 |          300
