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