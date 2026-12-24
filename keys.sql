-- Keys and relationships practice (24 Dec 2026)

DROP TABLE IF EXISTS bills;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE bills (
    bill_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    amount INT
);

INSERT INTO customers (name) VALUES ('Ravi'), ('Anu'), ('Sita');

INSERT INTO bills (customer_id, amount) VALUES
(1, 250), (2, 400), (1, 150), (3, 300), (2, 100);

-- 1. Foreign key check (commented out because it fails on purpose)
-- INSERT INTO bills (customer_id, amount) VALUES (9, 500);
-- Output:
--   ERROR: insert or update on table "bills" violates foreign key constraint

-- 2. A customer with no bills
INSERT INTO customers (name) VALUES ('Kiran');

-- 3. Every customer with their bills (LEFT JOIN keeps Kiran)
SELECT customers.name, bills.amount
FROM customers
LEFT JOIN bills ON customers.customer_id = bills.customer_id;
-- Output:
--   name  | amount
--   Ravi  |    250
--   Anu   |    400
--   Ravi  |    150
--   Sita  |    300
--   Anu   |    100
--   Kiran |

-- 4. Total per customer, highest first, 0 instead of NULL
SELECT customers.name, COALESCE(SUM(bills.amount), 0) AS total
FROM customers
LEFT JOIN bills ON customers.customer_id = bills.customer_id
GROUP BY customers.customer_id, customers.name
ORDER BY total DESC;
-- Output:
--   name  | total
--   Anu   |   500
--   Ravi  |   400
--   Sita  |   300
--   Kiran |     0
