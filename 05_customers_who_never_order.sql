-- Question 5: Customers Who Never Order
-- Difficulty: Easy
-- SQL dialect: MySQL 8.0
--
-- Task: Find customers who do not have any matching order.

CREATE TABLE Customers (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Orders (
    id INT PRIMARY KEY,
    customerId INT,
    FOREIGN KEY (customerId) REFERENCES Customers(id)
);

INSERT INTO Customers (id, name) VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Carol'),
(4, 'David');

INSERT INTO Orders (id, customerId) VALUES
(101, 1),
(102, 3);

SELECT c.name AS Customers
FROM Customers c
LEFT JOIN Orders o
    ON c.id = o.customerId
WHERE o.id IS NULL
ORDER BY c.id;

-- Expected output:
-- +-----------+
-- | Customers |
-- +-----------+
-- | Bob       |
-- | David     |
-- +-----------+

-- Explanation:
-- LEFT JOIN keeps every customer, even when no order matches.
-- For customers without an order, o.id is NULL.
-- The WHERE clause selects only those customers.
