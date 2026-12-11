# INFOMAN1 — Week 7 Lab Answers


## Task 1 — Complex Student Roster

**Approach / explanation:**
The IN operator selects students with either of the two specified majors. The LIKE 'S%' condition finds students whose last names begin with S, while NOT excludes students enrolled in the Online section. The IN operator makes the query shorter, cleaner, and easier to understand when chec


**Code / query used (if applicable):**
```sql
USE university_db;

SELECT
    first_name,
    last_name,
    major
FROM students
WHERE major IN ('Computer Science', 'Information Technology')
AND last_name LIKE 'S%'
AND NOT (section = 'Online');
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task1_output.png`

**Reflection question:**
Why is it often better to use the `IN` operator rather than chaining multiple `OR` conditions when filtering by a specific list of values?

The IN operator makes the query shorter, cleaner, and easier to understand when checking multiple possible values. It also makes the conditions easier to maintain.

---

## Task 2 — Formatting Employee Data

**Approach / explanation:**
I used LEFT() to get the first letter of each instructor's first name. CONCAT() combines the initial, last name, and salary, while ROUND() rounds the salary to the nearest whole number. I also used an alias to rename the output column and LIMIT 5 to display only five records.


**Code / query used (if applicable):**
```sql
SELECT
    CONCAT(
        LEFT(first_name, 1),
        '. ',
        last_name,
        ' ($',
        ROUND(salary),
        ')'
    ) AS `Instructor Details`
FROM instructors
LIMIT 5;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task2_output.png`

**Reflection question:**
How do string functions like `CONCAT` affect the performance of a query compared to retrieving raw columns and formatting them in the application layer (e.g., in Java or Python)?

String functions such as CONCAT allow data to be formatted directly in SQL, reducing the need for additional formatting in the application. However, performing too many functions on large amounts of data can affect query performance.

---

## Task 3 — Project Deadline Analysis

**Approach / explanation:**
I used DATEDIFF() to calculate the number of days between the assigned date and due date. The WHERE condition filters assignments with durations greater than 14 days, while ORDER BY DESC arranges the results from the longest duration to the shortest.

**Code / query used (if applicable):**
```sql
SELECT
    assignment_name,
    DATEDIFF(due_date, assigned_date) AS Days_To_Complete
FROM assignments
WHERE DATEDIFF(due_date, assigned_date) > 14
ORDER BY Days_To_Complete DESC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task3_output.png`

**Reflection question:**
Why is column aliasing particularly important when using mathematical or date functions in the `SELECT` clause?

Column aliases make query results easier to read and understand. Instead of displaying a complicated function name, an alias provides a meaningful label such as Days_To_Complete.

---

## Task 4 — Comprehensive Data Audit

**Approach / explanation:**
I used IS NULL to find courses without descriptions and BETWEEN 4 AND 6 to identify courses with credits ranging from 4 to 6. The LIKE '%ADV%' condition checks whether the course code contains ADV. Parentheses are important because MySQL evaluates AND before OR. By grouping the first two conditions, the query ensures that the course code must contain ADV regardless of which of the first two conditions is satisfied.

**Code / query used (if applicable):**
```sql
SELECT
    course_code,
    course_name,
    credits
FROM courses
WHERE
    (
        course_description IS NULL
        OR credits BETWEEN 4 AND 6
    )
    AND course_code LIKE '%ADV%'
ORDER BY course_name ASC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task4_output.png`

**Reflection question:**
Explain how MySQL evaluates the expression `A OR B AND C`. How did you use parentheses (if you did) to ensure your query filtered the exact data requested in the instructions?

MySQL evaluates AND before OR. Therefore, A OR B AND C is interpreted as A OR (B AND C). I used parentheses to make the intended condition (A OR B) AND C, ensuring that every returned course must have ADV in its course code.

---

## Self-Check

- [✅] All tasks committed with individual, meaningful commit messages
- [✅] All files placed inside `week07/`
- [✅] This file completed and renamed `answers.md`
- [✅] Repository link pasted into Moodle (no files uploaded)
