-- SQL joins practice, 23 Dec 2026

CREATE TEMP TABLE students (id INT PRIMARY KEY, name TEXT);
CREATE TEMP TABLE marks (student_id INT, subject TEXT, score INT);

INSERT INTO students VALUES (1,'Asha'), (2,'Ravi'), (3,'Kiran');
INSERT INTO marks VALUES (1,'SQL',80), (1,'Python',70), (2,'SQL',60);

-- 1. INNER JOIN: only matching rows
SELECT students.name, marks.subject, marks.score
FROM students
INNER JOIN marks ON students.id = marks.student_id;
-- Output:
-- name | subject | score
-- -----+---------+------
-- Asha | SQL     | 80
-- Asha | Python  | 70
-- Ravi | SQL     | 60
-- (3 rows)

-- 2. LEFT JOIN: every student, NULL where there are no marks
SELECT students.name, marks.subject, marks.score
FROM students
LEFT JOIN marks ON students.id = marks.student_id;
-- Output:
-- name  | subject | score
-- ------+---------+------
-- Asha  | SQL     | 80
-- Asha  | Python  | 70
-- Ravi  | SQL     | 60
-- Kiran | NULL    | NULL
-- (4 rows)

-- 3. Students with no marks
SELECT students.name
FROM students
LEFT JOIN marks ON students.id = marks.student_id
WHERE marks.student_id IS NULL;
-- Output:
-- name
-- -----
-- Kiran
-- (1 row)

-- 4. Total score per student
SELECT students.name, COALESCE(SUM(marks.score), 0) AS total
FROM students
LEFT JOIN marks ON students.id = marks.student_id
GROUP BY students.name
ORDER BY total DESC;
-- Output:
-- name  | total
-- ------+------
-- Asha  | 150
-- Ravi  | 60
-- Kiran | 0
-- (3 rows)

-- 5. SQL score for every student (filter in ON, not WHERE)
SELECT students.name, marks.score
FROM students
LEFT JOIN marks ON students.id = marks.student_id
  AND marks.subject = 'SQL'
ORDER BY marks.score DESC NULLS LAST;
-- Output:
-- name  | score
-- ------+------
-- Asha  | 80
-- Ravi  | 60
-- Kiran | NULL
-- (3 rows)

-- 6. Number of marks per student
SELECT students.name, COUNT(marks.student_id) AS total_marks
FROM students
LEFT JOIN marks ON students.id = marks.student_id
GROUP BY students.name
ORDER BY total_marks DESC;
-- Output:
-- name  | total_marks
-- ------+------------
-- Asha  | 2
-- Ravi  | 1
-- Kiran | 0
-- (3 rows)
