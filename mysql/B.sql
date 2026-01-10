mysql> INSERT INTO departments (department_name) VALUES
    -> ('CSE'),('ECE'),('ME'),('CE'),('EEE');
Query OK, 5 rows affected (0.03 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select*from departments;
+---------------+-----------------+
| department_id | department_name |
+---------------+-----------------+
|             4 | CE              |
|             1 | CSE             |
|             2 | ECE             |
|             5 | EEE             |
|             3 | ME              |
+---------------+-----------------+
5 rows in set (0.00 sec)

mysql> INSERT INTO students (name,email,gender,dob,department_id) VALUES
    -> ('Amit','amit@gmail.com','Male','2002-01-10',1),
    -> ('Neha','neha@gmail.com','Female','2002-03-12',1),
    -> ('Rahul','rahul@gmail.com','Male','2001-07-22',2),
    -> ('Priya','priya@gmail.com','Female','2002-11-05',3),
    -> ('Karan','karan@gmail.com','Male','2001-09-15',4),
    -> ('Anita','anita@gmail.com','Female','2002-05-30',2),
    -> ('Ravi','ravi@gmail.com','Male','2001-12-20',1),
    -> ('Pooja','pooja@gmail.com','Female','2002-06-18',5),
    -> ('Vikas','vikas@gmail.com','Male','2001-04-14',3),
    -> ('Sneha','sneha@gmail.com','Female','2002-08-09',4);
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> select*from students;
+------------+-------+-----------------+--------+------------+---------------+
| student_id | name  | email           | gender | dob        | department_id |
+------------+-------+-----------------+--------+------------+---------------+
|          1 | Amit  | amit@gmail.com  | Male   | 2002-01-10 |             1 |
|          2 | Neha  | neha@gmail.com  | Female | 2002-03-12 |             1 |
|          3 | Rahul | rahul@gmail.com | Male   | 2001-07-22 |             2 |
|          4 | Priya | priya@gmail.com | Female | 2002-11-05 |             3 |
|          5 | Karan | karan@gmail.com | Male   | 2001-09-15 |             4 |
|          6 | Anita | anita@gmail.com | Female | 2002-05-30 |             2 |
|          7 | Ravi  | ravi@gmail.com  | Male   | 2001-12-20 |             1 |
|          8 | Pooja | pooja@gmail.com | Female | 2002-06-18 |             5 |
|          9 | Vikas | vikas@gmail.com | Male   | 2001-04-14 |             3 |
|         10 | Sneha | sneha@gmail.com | Female | 2002-08-09 |             4 |
+------------+-------+-----------------+--------+------------+---------------+
10 rows in set (0.00 sec)

mysql> INSERT INTO courses (course_name,department_id,credits) VALUES
    -> ('DBMS',1,4),
    -> ('OS',1,3),
    -> ('Networks',2,4),
    -> ('Electronics',2,3),
    -> ('Thermodynamics',3,4),
    -> ('Structures',4,3),
    -> ('Power Systems',5,4),
    -> ('Mathematics',1,3);
Query OK, 8 rows affected (0.01 sec)
Records: 8  Duplicates: 0  Warnings: 0

mysql> select*from courses;
+-----------+----------------+---------------+---------+
| course_id | course_name    | department_id | credits |
+-----------+----------------+---------------+---------+
|         1 | DBMS           |             1 |       4 |
|         2 | OS             |             1 |       3 |
|         3 | Networks       |             2 |       4 |
|         4 | Electronics    |             2 |       3 |
|         5 | Thermodynamics |             3 |       4 |
|         6 | Structures     |             4 |       3 |
|         7 | Power Systems  |             5 |       4 |
|         8 | Mathematics    |             1 |       3 |
+-----------+----------------+---------------+---------+
8 rows in set (0.00 sec)

mysql> INSERT INTO enrollments (student_id,course_id,enrollment_date) VALUES
    -> (1,1,'2024-01-01'),(1,2,'2024-01-01'),
    -> (2,1,'2024-01-01'),
    -> (3,3,'2024-01-01'),
    -> (4,5,'2024-01-01'),
    -> (5,6,'2024-01-01'),
    -> (6,4,'2024-01-01'),
    -> (7,2,'2024-01-01'),
    -> (8,7,'2024-01-01'),
    -> (9,5,'2024-01-01'),
    -> (10,6,'2024-01-01'),
    -> (2,8,'2024-01-01'),
    -> (3,8,'2024-01-01'),
    -> (4,1,'2024-01-01'),
    -> (5,2,'2024-01-01');
Query OK, 15 rows affected (0.01 sec)
Records: 15  Duplicates: 0  Warnings: 0

mysql> select*from enrollments;
+---------------+------------+-----------+-----------------+
| enrollment_id | student_id | course_id | enrollment_date |
+---------------+------------+-----------+-----------------+
|             1 |          1 |         1 | 2024-01-01      |
|             2 |          1 |         2 | 2024-01-01      |
|             3 |          2 |         1 | 2024-01-01      |
|             4 |          3 |         3 | 2024-01-01      |
|             5 |          4 |         5 | 2024-01-01      |
|             6 |          5 |         6 | 2024-01-01      |
|             7 |          6 |         4 | 2024-01-01      |
|             8 |          7 |         2 | 2024-01-01      |
|             9 |          8 |         7 | 2024-01-01      |
|            10 |          9 |         5 | 2024-01-01      |
|            11 |         10 |         6 | 2024-01-01      |
|            12 |          2 |         8 | 2024-01-01      |
|            13 |          3 |         8 | 2024-01-01      |
|            14 |          4 |         1 | 2024-01-01      |
|            15 |          5 |         2 | 2024-01-01      |
+---------------+------------+-----------+-----------------+
15 rows in set (0.00 sec)

mysql> INSERT INTO marks (student_id,course_id,marks_obtained) VALUES
    -> (1,1,85),(1,2,78),(2,1,90),(3,3,65),(4,5,72),
    -> (5,6,60),(6,4,88),(7,2,55),(8,7,70),
    -> (9,5,95),(10,6,68),(2,8,80),(3,8,75),
    -> (4,1,82),(5,2,58);
Query OK, 15 rows affected (0.01 sec)
Records: 15  Duplicates: 0  Warnings: 0

mysql> select*from marks;
+---------+------------+-----------+----------------+
| mark_id | student_id | course_id | marks_obtained |
+---------+------------+-----------+----------------+
|       1 |          1 |         1 |             85 |
|       2 |          1 |         2 |             78 |
|       3 |          2 |         1 |             90 |
|       4 |          3 |         3 |             65 |
|       5 |          4 |         5 |             72 |
|       6 |          5 |         6 |             60 |
|       7 |          6 |         4 |             88 |
|       8 |          7 |         2 |             55 |
|       9 |          8 |         7 |             70 |
|      10 |          9 |         5 |             95 |
|      11 |         10 |         6 |             68 |
|      12 |          2 |         8 |             80 |
|      13 |          3 |         8 |             75 |
|      14 |          4 |         1 |             82 |
|      15 |          5 |         2 |             58 |
+---------+------------+-----------+----------------+
15 rows in set (0.00 sec)

mysql> select*from students;
+------------+-------+-----------------+--------+------------+---------------+
| student_id | name  | email           | gender | dob        | department_id |
+------------+-------+-----------------+--------+------------+---------------+
|          1 | Amit  | amit@gmail.com  | Male   | 2002-01-10 |             1 |
|          2 | Neha  | neha@gmail.com  | Female | 2002-03-12 |             1 |
|          3 | Rahul | rahul@gmail.com | Male   | 2001-07-22 |             2 |
|          4 | Priya | priya@gmail.com | Female | 2002-11-05 |             3 |
|          5 | Karan | karan@gmail.com | Male   | 2001-09-15 |             4 |
|          6 | Anita | anita@gmail.com | Female | 2002-05-30 |             2 |
|          7 | Ravi  | ravi@gmail.com  | Male   | 2001-12-20 |             1 |
|          8 | Pooja | pooja@gmail.com | Female | 2002-06-18 |             5 |
|          9 | Vikas | vikas@gmail.com | Male   | 2001-04-14 |             3 |
|         10 | Sneha | sneha@gmail.com | Female | 2002-08-09 |             4 |
+------------+-------+-----------------+--------+------------+---------------+
10 rows in se