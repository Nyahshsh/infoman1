# INFOMAN1 — Week 10 Lab Answers

Name:
Student ID:
GitHub repo: https://github.com/<STUDENT_GITHUB_USERNAME>/infoman1
Date submitted:

## Task 1 — Safe INSERT

**Approach / explanation:**
I used INSERT INTO to add the Scientific Calculator and Compass to the products table. I listed the target columns explicitly to make sure the values were placed in the correct fields. After each insertion, I used SELECT to check if the products were successfully added.

**Code / query used (if applicable):**
```sql
INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
('Scientific Calculator', 'CALC-SCI-001', 850.00, 20, 'Active');

SELECT *
FROM products
WHERE sku = 'CALC-SCI-001';

INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
('Compass', 'CMP-001', 120.00, 50, 'Active');

SELECT *
FROM products
WHERE sku = 'CMP-001';
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task1_output.png`

**Reflection question:**
_[Why does listing target columns explicitly make an INSERT safer, and what fills in for columns you omit?]_

Listing target columns explicitly makes an INSERT safer because it ensures that each value goes into its intended column. It also makes the query easier to understand and maintain. When columns are omitted, MySQL uses their default values if available. If there is no default, MySQL may use NULL if the column allows it. An AUTO_INCREMENT column can also generate its value automatically.

## Task 2 — UPDATE & DELETE Without Collateral Damage

**Approach / explanation:**
I first used SELECT statements to preview the exact records I wanted to change or delete. I used product_id as the condition because it is a stable and unique identifier. After executing the UPDATE and DELETE statements, I used SELECT again to verify the results.

**Code / query used (if applicable):**
```sql
-- Preview Calculator
SELECT *
FROM products
WHERE product_id = 6;

-- Update Calculator price
UPDATE products
SET price = 875.00
WHERE product_id = 6;

-- Verify Calculator price
SELECT *
FROM products
WHERE product_id = 6;


-- Preview Eraser
SELECT *
FROM products
WHERE product_id = 5;

-- Delete Eraser
DELETE FROM products
WHERE product_id = 5;

-- Verify Eraser deletion
SELECT *
FROM products
WHERE product_id = 5;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task2_output.png`

**Reflection question:**
_[What would your UPDATE and DELETE have done without their WHERE clauses, and why is a stable identifier safer than a name?]_

Without a WHERE clause, the UPDATE statement would change the price of every product in the table, while the DELETE statement would remove every product record. Using a stable identifier such as product_id is safer than using a name because names can be repeated, changed, or misspelled. A unique ID helps make sure that only the intended record is affected.

## Task 3 — Self Join & Cross Join

**Approach / explanation:**
I used a self join to connect employees with their managers using manager_id and employee_id. I used two aliases, e and m, to represent the employee and manager records. For the CROSS JOIN, I combined the colors and sizes tables to display every possible color-size combination.

**Code / query used (if applicable):**
```sql
-- SELF JOIN
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id
ORDER BY e.employee_id;

-- CROSS JOIN
SELECT
    c.color_name,
    s.size_name
FROM colors AS c
CROSS JOIN sizes AS s
ORDER BY c.color_name, s.size_name;

-- Count combinations
SELECT COUNT(*) AS total_combinations
FROM colors
CROSS JOIN sizes;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task3_output.png`

**Reflection question:**
_[Why does the self join need two aliases and a LEFT JOIN, and when is a CROSS JOIN the deliberate choice rather than a missing ON?]_

The self join needs two aliases because the employees table is being used twice: once for the employee and once for the manager. A LEFT JOIN keeps Lea in the result even though she has no manager assigned, so her manager appears as NULL. A CROSS JOIN is useful when intentionally generating all possible combinations, such as creating notebook products in different colors and sizes. It must not happen accidentally because missing or incorrect join conditions can create unnecessary combinations and incorrect results.

## Task 4 — Constraints & Table Evolution

**Approach / explanation:**
I used ALTER TABLE to modify the products table and add a contact_number column. I then added NOT NULL, UNIQUE, and CHECK constraints to enforce the bookstore’s data rules. I tested each constraint using a valid INSERT and an invalid INSERT to confirm that MySQL accepts correct data and rejects incorrect data.

**Code / query used (if applicable):**
```sql
-- Add contact_number
ALTER TABLE products
ADD COLUMN contact_number VARCHAR(20);

-- Add NOT NULL constraint
ALTER TABLE products
MODIFY product_name VARCHAR(100) NOT NULL;

-- Valid INSERT
INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
('Test Notebook', 'TEST-NB-001', 50.00, 10, 'Active');

-- Invalid INSERT: NULL product name
INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
(NULL, 'TEST-NB-002', 50.00, 10, 'Active');


-- Add UNIQUE constraint
ALTER TABLE products
ADD CONSTRAINT unique_product_sku UNIQUE (sku);

-- Valid INSERT
INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
('Test Pen', 'TEST-PEN-001', 20.00, 15, 'Active');

-- Invalid INSERT: duplicate SKU
INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
('Another Test Pen', 'TEST-PEN-001', 25.00, 20, 'Active');


-- Add CHECK constraint
ALTER TABLE products
ADD CONSTRAINT check_positive_price CHECK (price > 0);

-- Valid INSERT
INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
('Test Ruler', 'TEST-RL-001', 15.00, 30, 'Active');

-- Invalid INSERT: negative price
INSERT INTO products
(product_name, sku, price, stock_quantity, status)
VALUES
('Invalid Product', 'TEST-INVALID-001', -10.00, 5, 'Active');


-- Check MySQL version and table structure
SELECT VERSION();
DESCRIBE products;
SHOW CREATE TABLE products;
```

**Evidence (screenshot filename, output, or file reference in this folder):**
`task4_output.png`

**Reflection question:**
_[Why do constraints block future bad writes without repairing old bad rows, and what must you do before adding NOT NULL?]_

Constraints prevent future invalid data from being inserted or updated, but they do not automatically repair records that were already incorrect. Before adding a NOT NULL constraint, I must check the existing records for NULL values in that column and correct them first. This helps prevent errors when modifying the table structure.

## Task 5 — Reflection

**Approach / explanation:**
I compared application-level checks and database-level constraints based on how they help maintain reliable bookstore records. I also considered how mistakes in SQL statements can affect multiple records and why checking queries before executing them is important.

**Reflection question:**
_[When would you trust the application form versus the database constraint to enforce a rule, and what single symptom would tell you the wrong layer was trusted?]_

For a campus bookstore, I would use both application-level checks and database-level constraints because they have different purposes. Application-level checks help guide users before submitting information. For example, the bookstore form can tell an employee that a product name or SKU is missing. However, database constraints provide another layer of protection even if someone bypasses the form or enters data through another program.

In Task 4, the UNIQUE constraint on SKU prevents duplicate product codes from being saved. This is important because every product should have its own identifier. One mistake I observed was forgetting to include a WHERE clause in an UPDATE or DELETE statement. The symptom would be that multiple records are changed or removed instead of only the intended product. The fix is to preview the target record using SELECT, use a stable product ID in the WHERE clause, and verify the result afterward. Overall, application checks improve the user experience, while database constraints protect the actual stored data.

## Self-Check

- [✅] All tasks committed with individual, meaningful commit messages
- [✅] All files placed inside `week10/`
- [✅] This file completed and renamed `answers.md`
- [✅] Repository link pasted into Moodle (no files uploaded)
