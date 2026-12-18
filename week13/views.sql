
USE infoman1_normalization;

CREATE OR REPLACE VIEW student_enrollment_view AS
SELECT
    s.student_id,
    s.student_name,
    c.course_id,
    c.course_title,
    d.department_name,
    e.grade
FROM enrollments e
JOIN students s
    ON e.student_id = s.student_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN departments d
    ON c.dept_id = d.dept_id;

SELECT * FROM student_enrollment_view;
