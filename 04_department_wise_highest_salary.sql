-- Question 4: Department-wise Highest Salary
-- Difficulty: Medium
-- SQL dialect: MySQL 8.0
--
-- Task: Return the highest-paid employee(s) in each department.

CREATE TABLE Department (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    departmentId INT,
    FOREIGN KEY (departmentId) REFERENCES Department(id)
);

INSERT INTO Department (id, name) VALUES
(1, 'Engineering'),
(2, 'Sales');

INSERT INTO Employee (id, name, salary, departmentId) VALUES
(1, 'Alice', 90000, 1),
(2, 'Bob', 80000, 1),
(3, 'Carol', 75000, 2),
(4, 'David', 75000, 2),
(5, 'Eve', 70000, 2);

SELECT
    d.name AS Department,
    e.name AS Employee,
    e.salary AS Salary
FROM Employee e
JOIN Department d
    ON e.departmentId = d.id
JOIN (
    SELECT departmentId, MAX(salary) AS max_salary
    FROM Employee
    GROUP BY departmentId
) highest
    ON e.departmentId = highest.departmentId
   AND e.salary = highest.max_salary
ORDER BY d.name, e.name;

-- Expected output:
-- +-------------+----------+--------+
-- | Department  | Employee | Salary |
-- +-------------+----------+--------+
-- | Engineering | Alice    | 90000  |
-- | Sales       | Carol    | 75000  |
-- | Sales       | David    | 75000  |
-- +-------------+----------+--------+

-- Explanation:
-- The derived table finds the maximum salary per department.
-- Joining it back to Employee returns the employee rows matching that salary.
-- If employees tie for the highest salary, all are returned.
