mysql> SELECT s.name, c.course_name, m.marks_obtained
    -> FROM marks m
    -> JOIN students s ON m.student_id = s.student_id
    -> JOIN courses c ON m.course_id = c.course_id;
+-------+----------------+----------------+
| name  | course_name    | marks_obtained |
+-------+----------------+----------------+
| Amit  | DBMS           |             85 |
| Neha  | DBMS           |             90 |
| Priya | DBMS           |             82 |
| Amit  | OS             |             78 |
| Ravi  | OS             |             55 |
| Karan | OS             |             58 |
| Rahul | Networks       |             65 |
| Anita | Electronics    |             88 |
| Priya | Thermodynamics |             72 |
| Vikas | Thermodynamics |             95 |
| Karan | Structures     |             60 |
| Sneha | Structures     |             68 |
| Pooja | Power Systems  |             70 |
| Neha  | Mathematics    |             80 |
| Rahul | Mathematics    |             75 |
+-------+----------------+----------------+
15 rows in set (0.00 sec)

mysql> SELECT s.name
    -> FROM students s
    -> LEFT JOIN marks m ON s.student_id = m.student_id
    -> WHERE m.mark_id IS NULL;
Empty set (0.01 sec)

mysql>
mysql> SELECT d.department_name, COUNT(s.student_id) AS total_students
    -> FROM departments d
    -> LEFT JOIN students s ON d.department_id = s.department_id
    -> GROUP BY d.department_name;
+-----------------+----------------+
| department_name | total_students |
+-----------------+----------------+
| CE              |              2 |
| CSE             |              3 |
| ECE             |              2 |
| EEE             |              1 |
| ME              |              2 |
+-----------------+----------------+
5 rows in set (0.00 sec)

mysql> ^C
mysql> SELECT c.course_name, AVG(m.marks_obtained) AS avg_marks
    -> FROM courses c
    -> JOIN marks m ON c.course_id = m.course_id
    -> GROUP BY c.course_name;
+----------------+-----------+
| course_name    | avg_marks |
+----------------+-----------+
| DBMS           |   85.6667 |
| OS             |   63.6667 |
| Networks       |   65.0000 |
| Electronics    |   88.0000 |
| Thermodynamics |   83.5000 |
| Structures     |   64.0000 |
| Power Systems  |   70.0000 |
| Mathematics    |   77.5000 |
+----------------+-----------+
8 rows in set (0.01 sec)