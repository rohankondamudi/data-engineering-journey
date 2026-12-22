rohankondamudi=# SELECT branch, ROUND(AVG(marks)) AS avg_marks
rohankondamudi-# FROM students
rohankondamudi-# GROUP BY branch
rohankondamudi-# HAVING AVG(marks) > 70
rohankondamudi-# ORDER BY avg_marks DESC;
 branch | avg_marks 
--------+-----------
 ECE    |        77
 CSE    |        71
(2 rows)

rohankondamudi=# SELECT branch, ROUND(AVG(marks)) AS avg_marks
rohankondamudi-# FROM students
rohankondamudi-# WHERE marks > 60
rohankondamudi-# GROUP BY branch
rohankondamudi-# HAVING AVG(marks) > 70
rohankondamudi-# ORDER BY avg_marks DESC;
 branch | avg_marks 
--------+-----------
 IT     |        82
 ECE    |        77
 CSE    |        71
(3 rows)
