-- Question 3: Find Duplicate Emails
-- Difficulty: Easy
-- SQL dialect: MySQL 8.0
--
-- Task: Find email addresses that appear more than once.

CREATE TABLE Person (
    id INT PRIMARY KEY,
    email VARCHAR(100)
);

INSERT INTO Person (id, email) VALUES
(1, 'alice@example.com'),
(2, 'bob@example.com'),
(3, 'alice@example.com'),
(4, 'carol@example.com'),
(5, 'bob@example.com');

SELECT email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1;

-- Expected output (row order may vary):
-- +-------------------+
-- | email             |
-- +-------------------+
-- | alice@example.com |
-- | bob@example.com   |
-- +-------------------+

-- Explanation:
-- GROUP BY puts identical email addresses into groups.
-- COUNT(*) counts the rows in each group.
-- HAVING keeps only groups with more than one row.
