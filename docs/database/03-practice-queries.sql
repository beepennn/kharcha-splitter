-- =====================================================
-- Project: Kharcha Splitter
-- Day 4: PostgreSQL and Database Fundamentals
-- File: 03-practice-queries.sql
-- Purpose: Practice SQL operations and data retrieval
-- =====================================================

-- =====================================================
-- 1. READ Operations
-- =====================================================

-- Retrieve all users
SELECT *
FROM practice.users
ORDER BY id;

-- Retrieve all expenses
SELECT *
FROM practice.expenses
ORDER BY id;

-- Retrieve selected user columns
SELECT id, name, email
FROM practice.users
ORDER BY id;

-- Retrieve selected expense columns
SELECT title, amount
FROM practice.expenses
ORDER BY id;


-- =====================================================
-- 2. UPDATE Operations
-- =====================================================

-- Update Ram's bus fare from Rs. 300 to Rs. 350
UPDATE practice.expenses
SET amount = 350.00
WHERE title = 'Bus fare'
  AND paid_by = (
      SELECT id
      FROM practice.users
      WHERE email = 'ram@example.com'
  );

-- Verify the updated expense
SELECT *
FROM practice.expenses
WHERE title = 'Bus fare';


-- =====================================================
-- 3. DELETE and Transaction Operations
-- =====================================================

-- Start a transaction
BEGIN;

-- Temporarily delete the exam fee
DELETE FROM practice.expenses
WHERE title = 'Exam fee';

-- Verify the temporary deletion
SELECT *
FROM practice.expenses
ORDER BY id;

-- Undo the deletion
ROLLBACK;

-- Verify that the deleted record has been restored
SELECT *
FROM practice.expenses
ORDER BY id;


-- =====================================================
-- 4. INNER JOIN
-- =====================================================

-- Retrieve expenses with the names of the payers
SELECT
    e.id,
    e.title,
    e.amount,
    u.name AS paid_by
FROM practice.expenses AS e
INNER JOIN practice.users AS u
    ON e.paid_by = u.id
ORDER BY e.id;


-- =====================================================
-- 5. Aggregate Functions
-- =====================================================

-- Calculate total spending
SELECT SUM(amount) AS total_spending
FROM practice.expenses;

-- Calculate average expense
SELECT ROUND(AVG(amount), 2) AS average_expense
FROM practice.expenses;

-- Retrieve the highest expense
SELECT MAX(amount) AS highest_expense
FROM practice.expenses;

-- Retrieve the lowest expense
SELECT MIN(amount) AS lowest_expense
FROM practice.expenses;

-- Count total expenses
SELECT COUNT(*) AS total_expenses
FROM practice.expenses;


-- =====================================================
-- 6. GROUP BY
-- =====================================================

-- Calculate total amount paid by each user
SELECT
    u.name,
    SUM(e.amount) AS total_paid
FROM practice.users AS u
INNER JOIN practice.expenses AS e
    ON u.id = e.paid_by
GROUP BY u.id, u.name
ORDER BY total_paid DESC;


-- =====================================================
-- 7. Expense Summary
-- =====================================================

SELECT
    COUNT(*) AS total_expenses,
    SUM(amount) AS total_spending,
    ROUND(AVG(amount), 2) AS average_expense,
    MAX(amount) AS highest_expense,
    MIN(amount) AS lowest_expense
FROM practice.expenses;


-- =====================================================
-- 8. Independent Practice Challenges
-- =====================================================

-- Challenge 1:
-- Retrieve all expenses greater than Rs. 500.

SELECT *
FROM practice.expenses
WHERE amount > 500
ORDER BY amount DESC;


-- Challenge 2:
-- Display expenses from highest to lowest amount.

SELECT *
FROM practice.expenses
ORDER BY amount DESC;


-- Challenge 3:
-- Retrieve expenses paid by Bipin using his name.

SELECT
    e.id,
    e.title,
    e.amount,
    u.name AS paid_by
FROM practice.expenses AS e
INNER JOIN practice.users AS u
    ON e.paid_by = u.id
WHERE u.name = 'Bipin'
ORDER BY e.id;