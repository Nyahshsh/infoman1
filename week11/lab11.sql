CREATE DATABASE IF NOT EXISTS infoman1_normalization;
USE infoman1_normalization;

/* Reset tables for a clean execution */

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS enrollment_1nf;
DROP TABLE IF EXISTS student_enrollment;

/* SEED DATA */

CREATE TABLE student_enrollment (
  student_id INT,
  student_name VARCHAR(100),
  enrolled_courses VARCHAR(200),
  course_id VARCHAR(10),
  course_title VARCHAR(100),
  dept_id VARCHAR(10),
  department_name VARCHAR(100),
  grade DECIMAL(4,2)
);

INSERT INTO student_enrollment VALUES
(101, 'Ana Cruz', 'IT101, IT102', 'IT101', 'Database Systems', 'D01', 'Computing Studies', 1.50),
(102, 'Ben Lim', 'IT101', 'IT101', 'Database Systems', 'D01', 'Computing Studies', 1.75),
(101, 'Ana Cruz', 'IT101, IT102', 'IT102', 'Web Development', 'D01', 'Computing Studies', 1.25);


/* Task 1 */


SELECT dept_id, department_name, COUNT(*) AS rows_to_update
FROM student_enrollment
WHERE dept_id = 'D01'
GROUP BY dept_id, department_name;


SELECT course_id, course_title, dept_id, department_name
FROM student_enrollment
WHERE course_id = 'IT103';

SELECT student_id, student_name, course_id, course_title,
       dept_id, department_name, grade
FROM student_enrollment
WHERE student_id = 101 AND course_id = 'IT102';


/* Task 2 */

CREATE TABLE enrollment_1nf (
  enrollment_row_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  student_name VARCHAR(100) NOT NULL,
  course_id VARCHAR(10) NOT NULL,
  course_title VARCHAR(100) NOT NULL,
  dept_id VARCHAR(10) NOT NULL,
  department_name VARCHAR(100) NOT NULL,
  grade DECIMAL(4,2) NOT NULL
);

INSERT INTO enrollment_1nf
(student_id, student_name, course_id, course_title,
 dept_id, department_name, grade)
SELECT student_id, student_name, course_id, course_title,
       dept_id, department_name, grade
FROM student_enrollment;


SELECT *
FROM enrollment_1nf
ORDER BY student_id, course_id;


/* Task 3 */


CREATE TABLE students (
  student_id INT PRIMARY KEY,
  student_name VARCHAR(100) NOT NULL
);


CREATE TABLE courses (
  course_id VARCHAR(10) PRIMARY KEY,
  course_title VARCHAR(100) NOT NULL,
  dept_id VARCHAR(10) NOT NULL,
  department_name VARCHAR(100) NOT NULL
);


CREATE TABLE enrollments (
  student_id INT NOT NULL,
  course_id VARCHAR(10) NOT NULL,
  grade DECIMAL(4,2) NOT NULL,
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO students (student_id, student_name)
SELECT DISTINCT student_id, student_name
FROM enrollment_1nf;


INSERT INTO courses (course_id, course_title, dept_id, department_name)
SELECT DISTINCT course_id, course_title, dept_id, department_name
FROM enrollment_1nf;


INSERT INTO enrollments (student_id, course_id, grade)
SELECT student_id, course_id, grade
FROM enrollment_1nf;


SELECT s.student_id, s.student_name,
       c.course_id, c.course_title,
       c.dept_id, c.department_name,
       e.grade
FROM enrollments AS e
JOIN students AS s
ON e.student_id = s.student_id
JOIN courses AS c
ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_id;


/* Task 4 */
CREATE TABLE departments (
  dept_id VARCHAR(10) PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL
);


INSERT INTO departments (dept_id, department_name)
SELECT DISTINCT dept_id, department_name
FROM courses;


ALTER TABLE courses
ADD CONSTRAINT fk_courses_department
FOREIGN KEY (dept_id) REFERENCES departments(dept_id);


ALTER TABLE courses
DROP COLUMN department_name;


SELECT s.student_id, s.student_name,
       c.course_id, c.course_title,
       d.dept_id, d.department_name,
       e.grade
FROM enrollments AS e
JOIN students AS s
ON e.student_id = s.student_id
JOIN courses AS c
ON e.course_id = c.course_id
JOIN departments AS d
ON c.dept_id = d.dept_id
ORDER BY s.student_id, c.course_id;


SHOW TABLES;

DESCRIBE students;
DESCRIBE courses;
DESCRIBE departments;
DESCRIBE enrollments;
