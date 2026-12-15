-- Question 1: Second Highest Salary
-- Difficulty: Medium
-- SQL dialect: MySQL 8.0
--
-- Task: Find the second-highest DISTINCT salary.

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT
);

INSERT INTO Employee (id, name, salary) VALUES
(1, 'John', 50000),
(2, 'Alice', 70000),
(3, 'Bob', 60000),
(4, 'David', 90000),
(5, 'Sam', 70000);

SELECT MAX(salary) AS SecondHighestSalary
FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);

-- Expected output:
-- +--------------------+
-- | SecondHighestSalary|
-- +--------------------+
-- |       70000        |
-- +--------------------+

-- Explanation:
-- The subquery finds the highest salary (90000).
-- The outer query finds the maximum salary below it.
-- DISTINCT is handled by MAX, so duplicate salaries do not affect the answer.
