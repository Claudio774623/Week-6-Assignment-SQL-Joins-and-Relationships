-- ============================================================
-- Week 6 Assignment: SQL Joins and Relationships
-- Database: MySQL Classic Models
-- ============================================================

-- ------------------------------------------------------------
-- Question 1: INNER JOIN - Employees and Offices
-- Returns only employees that have a matching office.
-- officeCode exists in both tables, so it is qualified as e.officeCode.
-- ------------------------------------------------------------
SELECT e.firstName,
       e.lastName,
       e.email,
       e.officeCode
FROM employees AS e
INNER JOIN offices AS o
        ON e.officeCode = o.officeCode;

-- ------------------------------------------------------------
-- Question 2: LEFT JOIN - Products and Product Lines
-- Returns every product, plus its product line when one matches.
-- productLine exists in both tables, so it is qualified as p.productLine.
-- ------------------------------------------------------------
SELECT p.productName,
       p.productVendor,
       p.productLine
FROM products AS p
LEFT JOIN productlines AS pl
       ON p.productLine = pl.productLine;

-- ------------------------------------------------------------
-- Question 3: RIGHT JOIN - Customers and Orders
-- Returns every order, plus its customer when one matches.
-- customerNumber exists in both tables, so it is qualified as
-- o.customerNumber. LIMIT 10 keeps the first 10 orders, and
-- ORDER BY orderNumber makes "first" repeatable.
-- ------------------------------------------------------------
SELECT o.orderDate,
       o.shippedDate,
       o.status,
       o.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o
        ON c.customerNumber = o.customerNumber
ORDER BY o.orderNumber
LIMIT 10;
