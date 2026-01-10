mysql> -- 1. Students scoring above average
mysql> SELECT name FROM students
    -> WHERE student_id IN (
    ->     SELECT student_id FROM marks
    ->     WHERE marks_obtained > (SELECT AVG(marks_obtained) FROM marks)
    -> );
+-------+
| name  |
+-------+
| Amit  |
| Neha  |
| Rahul |
| Priya |
| Anita |
| Vikas |
+-------+
6 rows in set (0.02 sec)

mysql> SELECT name FROM students
    -> WHERE student_id = (
    ->     SELECT student_id FROM marks
    ->     ORDER BY marks_obtained DESC LIMIT 1
    -> );
+-------+
| name  |
+-------+
| Vikas |
+-------+
1 row in set (0.00 sec)

mysql> SELECT course_name FROM courses
    -> WHERE course_id NOT IN (
    ->     SELECT course_id FROM enrollments
    -> );
Empty set (0.01 sec)

mysql> SELECT DISTINCT s.name
    -> FROM students s
    -> JOIN enrollments e ON s.student_id = e.student_id
    -> JOIN courses c ON e.course_id = c.course_id
    -> JOIN departments d ON c.department_id = d.department_id
    -> WHERE d.department_name = 'CSE';
+-------+
| name  |
+-------+
| Amit  |
| Neha  |
| Priya |
| Ravi  |
| Karan |
| Rahul |
+-------+
6 rows in set (0.00 sec)