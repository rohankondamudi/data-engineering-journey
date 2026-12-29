-- ============================================================
-- Window functions, part 1 (Dec 29, 2026)
-- ROW_NUMBER, PARTITION BY, RANK vs DENSE_RANK, aggregates as windows
-- Tables: employees (see window_functions_questions.sql for setup)
-- ============================================================

-- Exercise 1: number every employee from highest salary to lowest
SELECT name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC, name) AS rn
FROM employees;
/*
   name    | salary | rn
-----------+--------+----
 Aarav     |  90000 |  1
 Bhavya    |  85000 |  2
 Chaitanya |  85000 |  3
 Kiran     |  80000 |  4
 Jahnavi   |  75000 |  5
 Lakshmi   |  75000 |  6
 Divya     |  70000 |  7
 Farhan    |  65000 |  8
 Eshwar    |  60000 |  9
 Gayathri  |  60000 | 10
 Harini    |  55000 | 11
 Imran     |  50000 | 12
(12 rows)
*/

-- Exercise 2: number employees within each department
SELECT name, salary, department,
       ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC, name) AS rn
FROM employees;
/*
   name    | salary | department  | rn
-----------+--------+-------------+----
 Aarav     |  90000 | Engineering |  1
 Bhavya    |  85000 | Engineering |  2
 Chaitanya |  85000 | Engineering |  3
 Divya     |  70000 | Engineering |  4
 Kiran     |  80000 | Finance     |  1
 Jahnavi   |  75000 | Finance     |  2
 Lakshmi   |  75000 | Finance     |  3
 Harini    |  55000 | HR          |  1
 Imran     |  50000 | HR          |  2
 Farhan    |  65000 | Sales       |  1
 Eshwar    |  60000 | Sales       |  2
 Gayathri  |  60000 | Sales       |  3
(12 rows)
*/

-- Exercise 3: ROW_NUMBER vs RANK vs DENSE_RANK
-- RANK skips numbers after a tie (2, 2, 4); DENSE_RANK doesn't (2, 2, 3).
SELECT name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS rn,
       RANK()       OVER (ORDER BY salary DESC) AS rnk,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS drnk
FROM employees;
/*
   name    | salary | rn | rnk | drnk
-----------+--------+----+-----+------
 Aarav     |  90000 |  1 |   1 |    1
 Bhavya    |  85000 |  2 |   2 |    2
 Chaitanya |  85000 |  3 |   2 |    2
 Kiran     |  80000 |  4 |   4 |    3
 Lakshmi   |  75000 |  5 |   5 |    4
 Jahnavi   |  75000 |  6 |   5 |    4
 Divya     |  70000 |  7 |   7 |    5
 Farhan    |  65000 |  8 |   8 |    6
 Gayathri  |  60000 |  9 |   9 |    7
 Eshwar    |  60000 | 10 |   9 |    7
 Harini    |  55000 | 11 |  11 |    8
 Imran     |  50000 | 12 |  12 |    9
(12 rows)
*/

-- Exercise 4: each employee vs their department's average salary
SELECT name,
       ROUND(AVG(salary) OVER (PARTITION BY department), 0) AS avg,
       salary - ROUND(AVG(salary) OVER (PARTITION BY department), 0) AS diff
FROM employees;
/*
   name    |  avg  |  diff
-----------+-------+--------
 Aarav     | 82500 |   7500
 Bhavya    | 82500 |   2500
 Chaitanya | 82500 |   2500
 Divya     | 82500 | -12500
 Lakshmi   | 76667 |  -1667
 Jahnavi   | 76667 |  -1667
 Kiran     | 76667 |   3333
 Harini    | 52500 |   2500
 Imran     | 52500 |  -2500
 Eshwar    | 61667 |  -1667
 Farhan    | 61667 |   3333
 Gayathri  | 61667 |  -1667
(12 rows)
*/

-- Exercise 5: department headcount and each person's share of the salary total
-- Multiply by 100.0 before dividing to avoid whole-number division.
SELECT name, department, salary,
       COUNT(*) OVER (PARTITION BY department) AS emp_count,
       ROUND(salary * 100.0 / SUM(salary) OVER (PARTITION BY department), 1) AS percentage
FROM employees;
/*
   name    | department  | salary | emp_count | percentage
-----------+-------------+--------+-----------+------------
 Aarav     | Engineering |  90000 |         4 |       27.3
 Bhavya    | Engineering |  85000 |         4 |       25.8
 Chaitanya | Engineering |  85000 |         4 |       25.8
 Divya     | Engineering |  70000 |         4 |       21.2
 Lakshmi   | Finance     |  75000 |         3 |       32.6
 Jahnavi   | Finance     |  75000 |         3 |       32.6
 Kiran     | Finance     |  80000 |         3 |       34.8
 Harini    | HR          |  55000 |         2 |       52.4
 Imran     | HR          |  50000 |         2 |       47.6
 Eshwar    | Sales       |  60000 |         3 |       32.4
 Farhan    | Sales       |  65000 |         3 |       35.1
 Gayathri  | Sales       |  60000 |         3 |       32.4
(12 rows)
*/
