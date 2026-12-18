
USE infoman1_normalization;

INSERT INTO departments
(department_id, department_name)
VALUES
('D01', 'Computing Studies'),
('D02', 'Business Studies'),
('D03', 'Information Technology');

INSERT INTO students
(student_id, first_name, last_name, email)
VALUES
(101, 'Ana', 'Cruz', 'ana.cruz@example.com'),
(102, 'Ben', 'Lim', 'ben.lim@example.com'),
(103, 'Carlo', 'Reyes', 'carlo.reyes@example.com');

INSERT INTO courses
(course_code, course_name, department_id)
VALUES
('IT101', 'Database Systems', 'D01'),
('IT102', 'Web Development', 'D01'),
('BS101', 'Business Management', 'D02');

INSERT INTO enrollments
(student_id, course_id, enrollment_date, grade)
VALUES
(101, 1, '2026-12-01', 1.50),
(102, 2, '2026-12-02', 1.75),
(103, 3, '2026-12-03', 1.25),
(101, 2, '2026-12-04', 1.50),
(102, 1, '2026-12-05', 1.75);
