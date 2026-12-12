USE infoman1_canteen;

/* Task 1 */
SELECT
    s.student_name,
    s.program,
    o.order_id,
    o.order_date
FROM students AS s
INNER JOIN orders AS o
    ON s.student_id = o.student_id
ORDER BY o.order_id ASC;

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

/* Task 3 */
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