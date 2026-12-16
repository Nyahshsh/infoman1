
# INFOMAN1 — Week 11 Lab Answers

Name: Janiyah V. Tan

Student ID: 2511049

GitHub repo: https://github.com/Nyahshsh/infoman1

## Task 1 — Diagnose the Anomalies

**Approach / explanation:**

I used SELECT queries to check the repeated department information, search for the new course IT103, and identify Ana's IT102 enrollment. These queries helped me understand the update, insert, and delete anomalies in the original table.

**Code / query used:**

```sql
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
```

**Anomaly explanations:**

1. **Update Anomaly:** D01 appears in 3 rows, so changing the department name requires updating all 3 rows. This happens because department information is repeated.

2. **Insert Anomaly:** IT103 cannot be stored independently without also providing enrollment and student information. This happens because course and enrollment information are stored in one table.

3. **Delete Anomaly:** Removing Ana's IT102 row would also remove the only stored information about the Web Development course. This happens because course information depends on an enrollment row.

**Evidence:**

The first query returns 3 rows for D01. The IT103 query returns an empty result, while the last query displays Ana's IT102 enrollment.

**Reflection question:**

The insert anomaly surprised me most because the table does not have a separate place to save a course before a student enrolls. All three anomalies happen because different types of information are stored in one table.

## Task 2 — Reach First Normal Form

**Approach / explanation:**

I created a new table named enrollment_1nf with one row for every student-course pair. I removed the multi-valued course list and added enrollment_row_id as the primary key. This makes every value atomic and gives each record its own identity.

**Code / query used:**

```sql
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
FROM enrollment_1nf;
```

**Evidence:**

The SELECT query displays 3 records. Each record contains one student and one course instead of a comma-separated course list.

**Reflection question:**

Student names still repeat because one student can enroll in multiple courses. Second Normal Form removes this partial dependency by placing student information in a separate table.

## Task 3 — Reach Second Normal Form

**Approach / explanation:**

The composite key of the enrollment records is student_id and course_id. I separated the student information, course information, and enrollment information into three tables. I kept the grade in the enrollments table because it depends on both the student and the course.

**Functional dependencies:**

- student_id → student_name
- course_id → course_title, dept_id, department_name
- (student_id, course_id) → grade

**Code / query used:**

```sql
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
ON e.course_id = c.course_id;
```

**Evidence:**

The JOIN query returns the student names, course information, and grades from the three separate tables.

**Reflection question:**

Student name depends only on the student ID because the same student has the same name even when enrolled in different courses. Grade depends on the complete composite key because it belongs to one student's enrollment in one specific course.

## Task 4 — Reach Third Normal Form

**Approach / explanation:**

I identified the transitive dependency course_id → dept_id → department_name. I created a separate departments table and connected it to courses using dept_id as a foreign key. The final JOIN combines all four tables to display the complete enrollment information.

**Code / query used:**

```sql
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
ON c.dept_id = d.dept_id;
```

**Normalization decision path:**

- **Students:** No multi-valued cells, no partial dependency because student_id is a single-column primary key, and no transitive dependency.
- **Courses:** No multi-valued cells, no partial dependency because course_id is a single-column primary key, and no transitive department-name dependency.
- **Departments:** No multi-valued cells, no partial dependency because dept_id is a single-column primary key, and no transitive dependency.
- **Enrollments:** No multi-valued cells, grade depends on the complete composite key, and there is no transitive non-key dependency.

**Evidence:**

The four-table JOIN returns 3 records containing student names, course titles, department names, and grades.

**Reflection question:**

The department name is indirectly dependent because course_id determines dept_id, and dept_id determines department_name. The final JOIN proves that the information was not lost because all four tables can still be connected to display the complete report.

## Task 5 — Reflection

**Approach / explanation:**

I compared the original table with the final normalized tables. I used the repeated department information and the final JOIN as examples to understand why database normalization is important.

**Code / query used:**

No SQL query is required for this reflection.

**Evidence:**

The reflection is written below.

**Reflection question / 150–200 words:**

I would normalize a campus enrollment database to 3NF when the system needs accurate records that are easy to update. For example, in Task 1, the department name appeared in three rows. If the department name changed, every matching row would need to be updated, and one missed row could cause inconsistent data. In Task 4, storing the department name once in the departments table avoids that problem. However, a system may deliberately use some denormalized repetition in reports or read-only summaries when faster searching is important. The original tables should still remain properly normalized so updates are controlled.

One mistake I had to watch for was treating the student ID alone as the key of an enrollment record. That would not identify which course the student took if the student enrolled in more than one course. The symptom would be duplicate student IDs or an incorrect restriction that prevents a student from taking another course. I fixed the design by using the combination of student ID and course ID as the primary key of enrollments. This keeps each student-course record identifiable and keeps its grade attached to the correct enrollment.

## Self-Check

- [✅] All tasks committed with individual, meaningful commit messages
- [✅] All files placed inside week11/
- [✅] This file completed and renamed answers.md
- [✅] Repository link pasted into Moodle
