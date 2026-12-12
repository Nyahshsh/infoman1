# INFOMAN1 — Week 8 Lab Answers

Name: Janiyah V. Tan 
Student ID: 2511049
GitHub repo: https://github.com/<STUDENT_GITHUB_USERNAME>/infoman1

**Dataset check:** `SELECT COUNT(*) FROM employee;` returned: 500

## Task 1 — Pattern Matching Basics

**Approach / explanation:**
I used the LIKE operator with different wildcard characters to search for specific employee names and codes. The % wildcard matches any number of characters, while _ matches exactly one character. I also used COUNT(*) to verify that all 500 employee codes follow the required five-character format.

**Code / query used (if applicable):**
```sql
USE infoman1_week8;

/* Task 1.1 */
SELECT
    emp_id,
    first_name,
    last_name
FROM employee
WHERE last_name LIKE '%ez';

/* Task 1.2 */
SELECT
    emp_id,
    first_name,
    department
FROM employee
WHERE first_name LIKE 'Ma%';

/* Task 1.3A */
SELECT COUNT(*) AS Matching_Codes
FROM employee
WHERE emp_code LIKE 'E____';

/* Task 1.3B */
SELECT
    emp_code,
    first_name,
    last_name
FROM employee
WHERE emp_code LIKE 'E_0__';
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task1_output.png`

**Reflection question:**
_[Why do we use the `%` wildcard instead of the `_` wildcard when searching for fields containing a specific keyword?]_

We use % because it can represent any number of characters, making it more flexible when searching for specific words or patterns. The _ wildcard only represents one character, so it is more useful when searching for a specific character position or fixed-length pattern.

## Task 2 — Basic Aggregation

**Approach / explanation:**
I used aggregate functions to summarize the employee records and calculate payroll information. COUNT(*) counts all employees, while COUNT(commission) only counts employees with recorded commission values. I also used COALESCE() to replace NULL commission values with zero when calculating total compensation.

**Code / query used (if applicable):**
```sql
/* Task 2 */
SELECT
    COUNT(*) AS Total_Employees,
    COUNT(commission) AS Employees_With_Commission,
    SUM(salary) AS Total_Monthly_Payroll,
    AVG(salary) AS Average_Salary,
    MIN(hire_date) AS Earliest_Hire_Date,
    MAX(hire_date) AS Latest_Hire_Date,
    SUM(salary + COALESCE(commission, 0)) AS Total_Compensation
FROM employee;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task2_output.png`

**Reflection question:**
_[What is the difference between `COUNT(*)` and `COUNT(column_name)`?]_
COUNT(*) counts all rows in a table, regardless of whether some columns contain NULL values. On the other hand, COUNT(column_name) only counts rows where the specified column has a non-NULL value.

## Task 3 — Grouping Data

**Approach / explanation:**
COUNT(*) counts all rows in a table, regardless of whether some columns contain NULL values. On the other hand, COUNT(column_name) only counts rows where the specified column has a non-NULL value.

**Code / query used (if applicable):**
```sql
/* TASK 3.1 */
SELECT
    department,
    COUNT(*) AS Headcount,
    AVG(salary) AS Average_Salary,
    COUNT(DISTINCT job_title) AS Unique_Job_Titles
FROM employee
GROUP BY department
ORDER BY department ASC;

/* Task 3.2 */
SELECT
    department,
    job_title,
    COUNT(*) AS Headcount
FROM employee
GROUP BY department, job_title
ORDER BY department ASC, job_title ASC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task3_output.png`

**Reflection question:**
_[Why is it generally invalid to include columns in the `SELECT` list that are not in the `GROUP BY` clause, unless they are inside an aggregate function?]_
It is generally invalid because a group can contain multiple values for a particular column, making it unclear which value should be displayed. Using aggregate functions or including the column in the GROUP BY clause ensures that the query produces organized and meaningful results.

## Task 4 — Advanced Filtering with HAVING

**Approach / explanation:**
It is generally invalid because a group can contain multiple values for a particular column, making it unclear which value should be displayed. Using aggregate functions or including the column in the GROUP BY clause ensures that the query produces organized and meaningful results.

**Code / query used (if applicable):**
```sql
/* Task 4.1 */
SELECT
    department,
    AVG(salary) AS Average_Salary
FROM employee
GROUP BY department
HAVING AVG(salary) > 70000
ORDER BY Average_Salary DESC;

/* Task 4.2 */
SELECT
    department,
    COUNT(*) AS Active_Headcount
FROM employee
WHERE status = 'Active'
GROUP BY department
HAVING COUNT(*) > 50
ORDER BY Active_Headcount DESC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task4_output.png`

**Reflection question:**
_[Why must we use the `HAVING` clause here instead of the `WHERE` clause to filter by the average value?]_
We must use HAVING because it filters the results after the records have been grouped and aggregated. The WHERE clause filters individual records before grouping, while HAVING allows us to filter departments based on their calculated average salary.

## Self-Check

- [✅] All tasks committed with individual, meaningful commit messages
- [✅] All files placed inside `week08/`
- [✅] This file completed and renamed `answers.md`
- [✅] Repository link pasted into Moodle (no files uploaded)
