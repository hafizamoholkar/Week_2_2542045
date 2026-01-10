mysql> SELECT s.*
    -> FROM students s
    -> JOIN departments d ON s.department_id = d.department_id
    -> WHERE d.department_name = 'CSE';
+------------+------+----------------+--------+------------+---------------+
| student_id | name | email          | gender | dob        | department_id |
+------------+------+----------------+--------+------------+---------------+
|          1 | Amit | amit@gmail.com | Male   | 2002-01-10 |             1 |
|          2 | Neha | neha@gmail.com | Female | 2002-03-12 |             1 |
|          7 | Ravi | ravi@gmail.com | Male   | 2001-12-20 |             1 |
+------------+------+----------------+--------+------------+---------------+
3 rows in set (0.01 sec)

mysql> SELECT c.course_name, d.department_name
    -> FROM courses c
    -> JOIN departments d ON c.department_id = d.department_id;
+----------------+-----------------+
| course_name    | department_name |
+----------------+-----------------+
| Structures     | CE              |
| DBMS           | CSE             |
| OS             | CSE             |
| Mathematics    | CSE             |
| Networks       | ECE             |
| Electronics    | ECE             |
| Power Systems  | EEE             |
| Thermodynamics | ME              |
+----------------+-----------------+
8 rows in set (0.00 sec)

mysql> SELECT student_id
    -> FROM enrollments
    -> GROUP BY student_id
    -> HAVING COUNT(course_id) > 1;
+------------+
| student_id |
+------------+
|          1 |
|          2 |
|          3 |
|          4 |
|          5 |
+------------+
5 rows in set (0.01 sec)

mysql> SELECT DISTINCT s.name
    -> FROM students s
    -> JOIN marks m ON s.student_id = m.student_id
    -> WHERE m.marks_obtained > 75;
+-------+
| name  |
+-------+
| Amit  |
| Neha  |
| Anita |
| Vikas |
| Priya |
+-------+
5 rows in set (0.00