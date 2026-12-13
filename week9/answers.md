# INFOMAN1 — Week 9 Lab Answers

Name: Janiyah V. Tan
Student ID: 2511049
GitHub repo: https://github.com/Nyahshsh/infoman1

## Task 1 — INNER JOIN Basics

**Approach / explanation:**
I used INNER JOIN to connect the students and orders tables using their student_id. This query only displays students who have matching records in the orders table. Students without orders are excluded from the results.

**Code / query used (if applicable):**
```sql
USE infoman1_canteen;

SELECT
    s.student_name,
    s.program,
    o.order_id,
    o.order_date
FROM students AS s
INNER JOIN orders AS o
    ON s.student_id = o.student_id
ORDER BY o.order_id ASC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task1_output.png`

**Reflection question:**
_[Why does an INNER JOIN hide students who never ordered, and when is that exactly the behavior a sales report wants?]_

INNER JOIN hides students who never ordered because they do not have matching records in the orders table. This behavior is useful in a sales report when we only want to display students who have made actual purchases and exclude those without transactions.

## Task 2 — Finding Missing Relationships

**Approach / explanation:**
I used LEFT JOIN to display all students, including those who do not have matching orders. Students without orders will display NULL in the order-related columns.

**Code / query used (if applicable):**
```sql
/* Task 2a */
SELECT
    s.student_name,
    s.program,
    o.order_id,
    o.order_date
FROM students AS s
LEFT JOIN orders AS o
    ON s.student_id = o.student_id
ORDER BY s.student_id, o.order_id;

/* Task 2b */
SELECT
    s.student_name,
    s.program,
    o.order_id
FROM students AS s
LEFT JOIN orders AS o
    ON s.student_id = o.student_id
WHERE o.order_id IS NULL;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task2_output.png`

**Reflection question:**
_[What does NULL mean in the unmatched columns of a LEFT JOIN, and why must you test it with IS NULL instead of equals?]_

NULL means that there is no matching record from the right table. We use IS NULL instead of equals because NULL represents a missing or unknown value and cannot be compared using a normal equality condition. IS NULL correctly identifies records without matching orders.

## Task 3 — Four-Table Canteen Report

**Approach / explanation:**
I used four tables: students, orders, order_items, and menu_items. I connected them using three INNER JOIN statements with their corresponding primary and foreign keys. I also used table aliases to make the query easier to read and calculated the line total by multiplying the quantity by the price.

**Code / query used (if applicable):**
```sql
SELECT
    s.student_name,
    s.program,
    o.order_id,
    m.item_name,
    oi.quantity,
    m.price,
    (oi.quantity * m.price) AS line_total
FROM students AS s
INNER JOIN orders AS o
    ON s.student_id = o.student_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN menu_items AS m
    ON oi.menu_id = m.menu_id
ORDER BY o.order_id ASC, m.item_name ASC;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task3_output.png`

**Reflection question:**
_[Why does each JOIN in a multi-table chain need its own ON condition, and what goes wrong when two joins share one?]_

Each JOIN needs its own ON condition to specify how two tables are related through their keys. Without the correct ON condition, the query may produce incorrect or unrelated records, duplicate results, or a Cartesian product. Having a separate ON condition for each JOIN ensures that the tables are connected correctly.

## Task 4 — Aliases, Filters, and the Silent Inner Join

**Approach / explanation:**
I used table aliases and JOIN statements to create a report showing buyers, ordered items, and their line totals for August 2026. I then compared an INNER JOIN with a LEFT JOIN that uses a WHERE condition on the order date. This demonstrated how filtering NULL values can remove students who do not have matching orders.

**Code / query used (if applicable):**
```sql
/* Task 4a */
SELECT
    s.student_name AS buyer,
    m.item_name AS item,
    (oi.quantity * m.price) AS line_total,
    o.order_date
FROM students AS s

INNER JOIN orders AS o
    ON s.student_id = o.student_id

INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id

INNER JOIN menu_items AS m
    ON oi.menu_id = m.menu_id

WHERE o.order_date >= '2026-08-01'

ORDER BY o.order_date DESC;

/* Task 4b */
SELECT
    s.student_name AS buyer,
    m.item_name AS item,
    (oi.quantity * m.price) AS line_total,
    o.order_date
FROM students AS s

LEFT JOIN orders AS o
    ON s.student_id = o.student_id

LEFT JOIN order_items AS oi
    ON o.order_id = oi.order_id

LEFT JOIN menu_items AS m
    ON oi.menu_id = m.menu_id

WHERE o.order_date >= '2026-08-01'

ORDER BY o.order_date DESC;

/* Task 4c */
SELECT
    s.student_name AS buyer,
    o.order_id,
    o.order_date
FROM students AS s

LEFT JOIN orders AS o
    ON s.student_id = o.student_id
    AND o.order_date >= '2026-08-01'

ORDER BY s.student_id, o.order_id;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task4_output.png`

**Reflection question:**
_[Why does adding WHERE on the right-side table remove the NULL rows a LEFT JOIN just preserved, and where should that rule live instead?]_

The WHERE condition removes NULL rows because it only accepts records that satisfy the specified date condition. Students without orders have NULL order dates, so they are excluded from the results. To preserve these students, the date condition should be placed in the ON clause instead of WHERE.

## Task 5 — Reflection

**Approach / explanation:**
I compared INNER JOIN and LEFT JOIN based on how they display matching and unmatched records. I used examples from the previous tasks to understand when each join is useful and how incorrect filtering can affect query results.

**Evidence (screenshot filename, output, or file reference in this folder):**

I would use LEFT JOIN for an all-students roster because it displays every student, including those who have not placed any orders. For example, in Task 2, Ben Lim and Cara Yu still appeared even though they had no matching records in the orders table. On the other hand, I would use INNER JOIN for a completed sales report because it only displays students who have matching orders and actual transactions.

One mistake I observed while working with joins was placing a condition in the WHERE clause when using LEFT JOIN. This caused students without orders to disappear from the results because their order dates were NULL. I fixed this by moving the date condition into the ON clause, allowing all students to remain in the result while only matching orders from August 2026.

A sign that I picked the wrong join would be missing students in a report that is supposed to include everyone, or seeing students without actual transactions in a report that should only show completed sales. Understanding the difference helps me produce more accurate database reports.

**Reflection question:**
_[Which join would you choose for an "all students including non-buyers" roster versus a "completed sales only" report, and what single symptom would tell you that you picked the wrong one?]_

## Self-Check

- [✅] All tasks committed with individual, meaningful commit messages
- [✅] All files placed inside `week9/`
- [✅] This file completed and renamed `answers.md`
- [✅] Repository link pasted into Moodle (no files uploaded)
