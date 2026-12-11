/* Task 1 */
USE university_db;

SELECT
    first_name,
    last_name,
    major
FROM students
WHERE major IN ('Computer Science', 'Information Technology')
AND last_name LIKE 'S%'
AND NOT (section = 'Online');

/* Task 2 */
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

/* Task 3 */
SELECT
    assignment_name,
    DATEDIFF(due_date, assigned_date) AS Days_To_Complete
FROM assignments
WHERE DATEDIFF(due_date, assigned_date) > 14
ORDER BY Days_To_Complete DESC;

/* Task 4 */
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