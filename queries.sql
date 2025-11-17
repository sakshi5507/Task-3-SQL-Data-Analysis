-- All SQL Queries for Task 3

-- 1. WHERE vs HAVING
SELECT country, COUNT(*) AS total_customers
FROM Customers
WHERE country != 'USA'
GROUP BY country
HAVING COUNT(*) > 1;

-- 2. INNER JOIN
SELECT o.order_id, c.name, o.amount
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id;

-- 3. LEFT JOIN
SELECT c.name, o.order_id
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id;

-- 4. RIGHT JOIN (MySQL)
SELECT c.name, o.order_id
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;

-- 5. ARPU Calculation
SELECT 
    AVG(total_spent) AS ARPU
FROM (
    SELECT customer_id, SUM(amount) AS total_spent
    FROM Orders
    GROUP BY customer_id
) AS t;

-- 6. Subquery Example
SELECT name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    GROUP BY customer_id
    HAVING SUM(amount) > (
        SELECT AVG(amount) FROM Orders
    )
);

-- 7. Index Optimization
CREATE INDEX idx_customer_id ON Orders(customer_id);

-- 8. Create a View
CREATE VIEW CustomerSpending AS
SELECT c.name, SUM(o.amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;

-- 9. NULL Handling
SELECT 
    name,
    COALESCE(country, 'Unknown') AS country
FROM Customers;
