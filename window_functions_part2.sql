-- ============================================================
-- Window functions, part 2 (Dec 29, 2026)
-- Running totals, moving averages (window frames), LAG, LEAD
-- Tables: daily_sales, employees (see window_functions_questions.sql)
-- ============================================================

-- Exercise 6: running total of Guntur's sales
-- ORDER BY inside OVER makes the sum run "from the first row up to this row".
SELECT sale_date, amount,
       SUM(amount) OVER (ORDER BY sale_date) AS running_total
FROM daily_sales
WHERE store = 'Guntur';
/*
 sale_date  | amount | running_total
------------+--------+---------------
 2026-12-01 |   1200 |          1200
 2026-12-02 |   1500 |          2700
 2026-12-03 |    900 |          3600
 2026-12-04 |   1800 |          5400
 2026-12-05 |   1700 |          7100
 2026-12-06 |   2100 |          9200
 2026-12-07 |   1600 |         10800
(7 rows)
*/

-- Exercise 7: running total per store
SELECT sale_date, store, amount,
       SUM(amount) OVER (PARTITION BY store ORDER BY sale_date) AS running_total
FROM daily_sales;
/*
 sale_date  |   store    | amount | running_total
------------+------------+--------+---------------
 2026-12-01 | Guntur     |   1200 |          1200
 2026-12-02 | Guntur     |   1500 |          2700
 2026-12-03 | Guntur     |    900 |          3600
 2026-12-04 | Guntur     |   1800 |          5400
 2026-12-05 | Guntur     |   1700 |          7100
 2026-12-06 | Guntur     |   2100 |          9200
 2026-12-07 | Guntur     |   1600 |         10800
 2026-12-01 | Vijayawada |   2000 |          2000
 2026-12-02 | Vijayawada |   1800 |          3800
 2026-12-03 | Vijayawada |   2200 |          6000
 2026-12-04 | Vijayawada |   2100 |          8100
 2026-12-05 | Vijayawada |   2500 |         10600
 2026-12-06 | Vijayawada |   2400 |         13000
 2026-12-07 | Vijayawada |   3000 |         16000
(14 rows)
*/

-- Exercise 8: 3-day moving average per store (today + 2 days before)
-- Without PARTITION BY store, the two stores' rows mix together.
SELECT sale_date, store, amount,
       ROUND(AVG(amount) OVER (PARTITION BY store ORDER BY sale_date
                               ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS three_day_avg
FROM daily_sales;
/*
 sale_date  |   store    | amount | three_day_avg
------------+------------+--------+---------------
 2026-12-01 | Guntur     |   1200 |       1200.00
 2026-12-02 | Guntur     |   1500 |       1350.00
 2026-12-03 | Guntur     |    900 |       1200.00
 2026-12-04 | Guntur     |   1800 |       1400.00
 2026-12-05 | Guntur     |   1700 |       1466.67
 2026-12-06 | Guntur     |   2100 |       1866.67
 2026-12-07 | Guntur     |   1600 |       1800.00
 2026-12-01 | Vijayawada |   2000 |       2000.00
 2026-12-02 | Vijayawada |   1800 |       1900.00
 2026-12-03 | Vijayawada |   2200 |       2000.00
 2026-12-04 | Vijayawada |   2100 |       2033.33
 2026-12-05 | Vijayawada |   2500 |       2266.67
 2026-12-06 | Vijayawada |   2400 |       2333.33
 2026-12-07 | Vijayawada |   3000 |       2633.33
(14 rows)
*/

-- Exercise 9: LAG, previous day's sales per store
SELECT sale_date, store, amount,
       LAG(amount) OVER (PARTITION BY store ORDER BY sale_date) AS prev_day
FROM daily_sales;
/*
 sale_date  |   store    | amount | prev_day
------------+------------+--------+----------
 2026-12-01 | Guntur     |   1200 |
 2026-12-02 | Guntur     |   1500 |     1200
 2026-12-03 | Guntur     |    900 |     1500
 2026-12-04 | Guntur     |   1800 |      900
 2026-12-05 | Guntur     |   1700 |     1800
 2026-12-06 | Guntur     |   2100 |     1700
 2026-12-07 | Guntur     |   1600 |     2100
 2026-12-01 | Vijayawada |   2000 |
 2026-12-02 | Vijayawada |   1800 |     2000
 2026-12-03 | Vijayawada |   2200 |     1800
 2026-12-04 | Vijayawada |   2100 |     2200
 2026-12-05 | Vijayawada |   2500 |     2100
 2026-12-06 | Vijayawada |   2400 |     2500
 2026-12-07 | Vijayawada |   3000 |     2400
(14 rows)
*/

-- Exercise 10: LEAD, next hire in the same department and the gap in days
SELECT name, department, hire_date,
       LEAD(name) OVER (PARTITION BY department ORDER BY hire_date) AS next_person,
       LEAD(hire_date) OVER (PARTITION BY department ORDER BY hire_date) - hire_date AS gap_days
FROM employees;
/*
   name    | department  | hire_date  | next_person | gap_days
-----------+-------------+------------+-------------+----------
 Aarav     | Engineering | 2021-03-15 | Bhavya      |      473
 Bhavya    | Engineering | 2022-07-01 | Chaitanya   |      193
 Chaitanya | Engineering | 2023-01-10 | Divya       |      406
 Divya     | Engineering | 2024-02-20 |             |
 Jahnavi   | Finance     | 2020-01-08 | Kiran       |      693
 Kiran     | Finance     | 2021-12-01 | Lakshmi     |      866
 Lakshmi   | Finance     | 2024-04-15 |             |
 Harini    | HR          | 2019-06-12 | Imran       |     1206
 Imran     | HR          | 2022-09-30 |             |
 Eshwar    | Sales       | 2020-11-05 | Farhan      |      286
 Farhan    | Sales       | 2021-08-18 | Gayathri    |      645
 Gayathri  | Sales       | 2023-05-25 |             |
(12 rows)
*/
