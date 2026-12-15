-- Question 2: Employees Earning More Than Their Managers
-- Difficulty: Easy
-- SQL dialect: MySQL 8.0
--
-- Task: List employees whose salary is greater than their manager's salary.

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    managerId INT NULL
);

INSERT INTO Employee (id, name, salary, managerId) VALUES
(1, 'John', 50000, NULL),
(2, 'Alice', 75000, 1),
(3, 'Bob', 60000, 1),
(4, 'David', 90000, 2);

SELECT e.name AS Employee
FROM Employee e
JOIN Employee m
    ON e.managerId = m.id
WHERE e.salary > m.salary;

-- Expected output:
-- +----------+
-- | Employee |
-- +----------+
-- | Alice    |
-- | David    |
-- +----------+

-- Explanation:
-- This is a self join: Employee is joined to itself.
-- e represents the employee and m represents that employee's manager.
-- The WHERE clause compares their salaries.
