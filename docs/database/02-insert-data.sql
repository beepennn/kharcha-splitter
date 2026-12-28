-- =====================================================
-- Project: Kharcha Splitter
-- Day 4: PostgreSQL and Database Fundamentals
-- File: 02-insert-data.sql
-- Purpose: Insert fictional users and expense records
-- =====================================================

-- =====================================================
-- 1. Insert Sample Users
-- =====================================================

INSERT INTO practice.users (name, email)
VALUES
    ('Bipin', 'bipin@example.com'),
    ('Ram', 'ram@example.com'),
    ('Sita', 'sita@example.com')
ON CONFLICT (email) DO NOTHING;

-- =====================================================
-- 2. Verify Inserted Users
-- =====================================================

SELECT *
FROM practice.users
ORDER BY id;

-- =====================================================
-- 3. Insert Sample Expenses
-- =====================================================

-- Momo party paid by Bipin
INSERT INTO practice.expenses (title, amount, paid_by)
SELECT 'Momo party', 900.00, id
FROM practice.users
WHERE email = 'bipin@example.com'
AND NOT EXISTS (
    SELECT 1
    FROM practice.expenses
    WHERE title = 'Momo party'
      AND paid_by = practice.users.id
);

-- Bus fare paid by Ram
INSERT INTO practice.expenses (title, amount, paid_by)
SELECT 'Bus fare', 300.00, id
FROM practice.users
WHERE email = 'ram@example.com'
AND NOT EXISTS (
    SELECT 1
    FROM practice.expenses
    WHERE title = 'Bus fare'
      AND paid_by = practice.users.id
);

-- Exam fee paid by Sita
INSERT INTO practice.expenses (title, amount, paid_by)
SELECT 'Exam fee', 1500.00, id
FROM practice.users
WHERE email = 'sita@example.com'
AND NOT EXISTS (
    SELECT 1
    FROM practice.expenses
    WHERE title = 'Exam fee'
      AND paid_by = practice.users.id
);

-- =====================================================
-- 4. Verify Inserted Expenses
-- =====================================================

SELECT *
FROM practice.expenses
ORDER BY id;