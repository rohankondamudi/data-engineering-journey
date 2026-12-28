-- SQL GROUP BY and HAVING practice (22 Dec 2026)
-- Sample data: recreated to match the recorded outputs, not the original rows.

DROP TABLE IF EXISTS pg_temp.students;  -- removes only a temporary table
CREATE TEMP TABLE students (name TEXT, branch TEXT, marks INT);

INSERT INTO students VALUES
('Asha', 'CSE', 65), ('Ravi', 'CSE', 77),
('Kiran', 'ECE', 70), ('Anu', 'ECE', 84),
('Sita', 'IT', 82), ('Teja', 'IT', 50);

-- 1. Branches with an average above 70
SELECT branch, ROUND(AVG(marks)) AS avg_marks
FROM students
GROUP BY branch
HAVING AVG(marks) > 70
ORDER BY avg_marks DESC;
-- Output:
--   branch | avg_marks
--   ECE    |        77
--   CSE    |        71

-- 2. Same, counting only marks above 60 (WHERE filters rows before grouping)
SELECT branch, ROUND(AVG(marks)) AS avg_marks
FROM students
WHERE marks > 60
GROUP BY branch
HAVING AVG(marks) > 70
ORDER BY avg_marks DESC;
-- Output:
--   branch | avg_marks
--   IT     |        82
--   ECE    |        77
--   CSE    |        71
