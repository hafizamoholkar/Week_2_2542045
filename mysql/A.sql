mysql> CREATE DATABASE college_db;
Query OK, 1 row affected (0.01 sec)

mysql> USE college_db;
Database changed
mysql> CREATE TABLE departments (
    ->     department_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     department_name VARCHAR(100) NOT NULL UNIQUE
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> desc departments;
+-----------------+--------------+------+-----+---------+----------------+
| Field           | Type         | Null | Key | Default | Extra          |
+-----------------+--------------+------+-----+---------+----------------+
| department_id   | int          | NO   | PRI | NULL    | auto_increment |
| department_name | varchar(100) | NO   | UNI | NULL    |                |
+-----------------+--------------+------+-----+---------+----------------+
2 rows in set (0.04 sec)

mysql> CREATE TABLE students (
    ->     student_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     name VARCHAR(100) NOT NULL,
    ->     email VARCHAR(100) UNIQUE NOT NULL,
    ->     gender ENUM('Male','Female','Other'),
    ->     dob DATE,
    ->     department_id INT,
    ->     FOREIGN KEY (department_id) REFERENCES departments(department_id)
    -> );
Query OK, 0 rows affected (0.03 sec)

mysql> desc students;
+---------------+-------------------------------+------+-----+---------+----------------+
| Field         | Type                          | Null | Key | Default | Extra          |
+---------------+-------------------------------+------+-----+---------+----------------+
| student_id    | int                           | NO   | PRI | NULL    | auto_increment |
| name          | varchar(100)                  | NO   |     | NULL    |                |
| email         | varchar(100)                  | NO   | UNI | NULL    |                |
| gender        | enum('Male','Female','Other') | YES  |     | NULL    |                |
| dob           | date                          | YES  |     | NULL    |                |
| department_id | int                           | YES  | MUL | NULL    |                |
+---------------+-------------------------------+------+-----+---------+----------------+
6 rows in set (0.01 sec)

mysql> CREATE TABLE courses (
    ->     course_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     course_name VARCHAR(100) NOT NULL,
    ->     department_id INT,
    ->     credits INT CHECK (credits > 0),
    ->     FOREIGN KEY (department_id) REFERENCES departments(department_id)
    -> );
Query OK, 0 rows affected (0.03 sec)

mysql> desc courses;
+---------------+--------------+------+-----+---------+----------------+
| Field         | Type         | Null | Key | Default | Extra          |
+---------------+--------------+------+-----+---------+----------------+
| course_id     | int          | NO   | PRI | NULL    | auto_increment |
| course_name   | varchar(100) | NO   |     | NULL    |                |
| department_id | int          | YES  | MUL | NULL    |                |
| credits       | int          | YES  |     | NULL    |                |
+---------------+--------------+------+-----+---------+----------------+
4 rows in set (0.01 sec)

mysql> CREATE TABLE enrollments (
    ->     enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     student_id INT,
    ->     course_id INT,
    ->     enrollment_date DATE,
    ->     FOREIGN KEY (student_id) REFERENCES students(student_id),
    ->     FOREIGN KEY (course_id) REFERENCES courses(course_id)
    -> );
Query OK, 0 rows affected (0.03 sec)

mysql> desc enrollments;
+-----------------+------+------+-----+---------+----------------+
| Field           | Type | Null | Key | Default | Extra          |
+-----------------+------+------+-----+---------+----------------+
| enrollment_id   | int  | NO   | PRI | NULL    | auto_increment |
| student_id      | int  | YES  | MUL | NULL    |                |
| course_id       | int  | YES  | MUL | NULL    |                |
| enrollment_date | date | YES  |     | NULL    |                |
+-----------------+------+------+-----+---------+----------------+
4 rows in set (0.00 sec)

mysql> CREATE TABLE marks (
    ->     mark_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     student_id INT,
    ->     course_id INT,
    ->     marks_obtained INT CHECK (marks_obtained BETWEEN 0 AND 100),
    ->     FOREIGN KEY (student_id) REFERENCES students(student_id),
    ->     FOREIGN KEY (course_id) REFERENCES courses(course_id)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> desc marks;
+----------------+------+------+-----+---------+----------------+
| Field          | Type | Null | Key | Default | Extra          |
+----------------+------+------+-----+---------+----------------+
| mark_id        | int  | NO   | PRI | NULL    | auto_increment |
| student_id     | int  | YES  | MUL | NULL    |                |
| course_id      | int  | YES  | MUL | NULL    |                |
| marks_obtained | int  | YES  |     | NULL    |                |
+----------------+------+------+-----+---------+----------------+
4 rows in set (0.00 sec)