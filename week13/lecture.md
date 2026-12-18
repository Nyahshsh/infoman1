
# INFOMAN1 Week 13 - Connected Database Foundation and Views

## 1. System Requirements

The system must be able to:

1. Add new student records.
2. View the list of registered students.
3. Add new departments.
4. Add and manage course records.
5. Enroll students in available courses.
6. Display student enrollment information with their courses and departments.

## 2. Baseline Audit

My project is a student enrollment database created during the previous normalization activity.

| Requirement | Current Status |
|---|---|
| Student table | Existing |
| Course table | Existing |
| Department table | Existing |
| Enrollment table | Existing |
| Primary and foreign keys | Needs verification |
| SQL view | To be completed |
| Application database connection | Needs verification |

The main goal of this activity is to improve my existing database and make sure that the tables are connected properly.

## 3. Entity Relationship Diagram

The database contains four main tables.

- Departments
- Students
- Courses
- Enrollments

### Relationships

- One department can have many courses.
- One student can have many enrollments.
- One course can have many enrollments.

### ERD

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    STUDENTS ||--o{ ENROLLMENTS : has
    COURSES ||--o{ ENROLLMENTS : includes

    DEPARTMENTS {
        varchar department_id PK
        varchar department_name
    }

    STUDENTS {
        int student_id PK
        varchar first_name
        varchar last_name
        varchar email
    }

    COURSES {
        int course_id PK
        varchar course_code
        varchar course_name
        varchar department_id FK
    }

    ENROLLMENTS {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        date enrollment_date
        decimal grade
    }
```

## 4. Functional Dependency and Normalization

A functional dependency means that one attribute determines another attribute.

For example, department_id determines department_name because every department has its own unique ID.

My database uses separate tables to avoid repeating the same student, course, and department information.

This helps prevent update anomalies because changing a student's information only requires updating the student table instead of changing multiple enrollment records.

## 5. Views Versus Tables

A table stores actual database records, while a normal SQL view stores a SELECT query definition.

My student_enrollment_view combines information from students, courses, departments, and enrollments.

The view displays updated information whenever the underlying tables change. It does not create another copy of the original records.

## 6. Application and Database Connection

The application connects to MySQL using a database driver.

The application sends an SQL SELECT query to retrieve student enrollment records. MySQL processes the query and returns the results, which the application can display.

The process is:

1. User opens the application.
2. Application connects to MySQL.
3. Application sends a SELECT query.
4. MySQL retrieves the records.
5. The records are returned to the application.
6. The application displays the information.

## 7. Database Credentials

Database credentials should be stored in environment variables or local configuration files that are excluded from GitHub.

This helps protect the database username and password from being exposed publicly.

The application should also use prepared statements and properly handle database connection errors.

## Conclusion

Through this activity, I learned how to organize database tables, connect related records using foreign keys, create SQL views, and understand how an application retrieves information from MySQL.
```
 
**Note:** The baseline audit uses preliminary statuses. Update them to match what you actually verify in your repository.

## Task 5: checkpoint.md

Open `checkpoint.md` and paste:

<CodeBlock language="markdown" editable>
# INFOMAN1 Week 13 - Checkpoint

## 1. Project Information

Project Name: Student Enrollment Database

Database Name: infoman1_normalization

Course: INFOMAN1

## 2. SQL Execution Order

The SQL files must be executed in this order:

1. schema.sql
2. seed.sql
3. views.sql

## 3. MySQL Version

Command used:

SELECT VERSION();

Actual MySQL Version: To be filled in after checking.

## 4. Configuration Variables

The application uses the following configuration variables:

- DB_HOST
- DB_PORT
- DB_NAME
- DB_USERNAME
- DB_PASSWORD

Actual credentials are stored outside the GitHub repository.

## 5. Application Information

Application Repository: [Enter your GitHub repository]

Branch: [Enter your actual branch]

Application Folder: [Enter your actual application folder]

## 6. Requirements and Evidence

| Requirement | Evidence |
|---|---|
| Create database tables | Schema inspection |
| Insert sample records | Seed data |
| Connect related tables | Foreign keys |
| Display enrollment information | SQL view |
| Retrieve database records | Application read |
| Reject invalid records | Constraint tests |

## 7. Known Issues

The database connection and application integration must be tested to confirm that all records can be retrieved successfully.

## 8. Change Log

- Created the Week 13 project folder.
- Prepared the database schema.
- Added sample records.
- Created the student enrollment view.
- Prepared database testing and application integration.
