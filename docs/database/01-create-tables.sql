-- =====================================================
-- Project: Kharcha Splitter
-- Day 4: PostgreSQL and Database Fundamentals
-- File: 01-create-tables.sql
-- Purpose: Create practice schema and database tables
-- =====================================================

-- Verify the current database and connected user
SELECT current_database(), current_user;

-- Create a separate schema for SQL practice
CREATE SCHEMA IF NOT EXISTS practice;

-- =====================================================
-- 1. Users Table
-- =====================================================

CREATE TABLE IF NOT EXISTS practice.users (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 2. Expenses Table
-- =====================================================

CREATE TABLE IF NOT EXISTS practice.expenses (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL CHECK (amount > 0),
    paid_by INTEGER NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_expense_user
        FOREIGN KEY (paid_by)
        REFERENCES practice.users(id)
);

-- =====================================================
-- 3. Verify Table Creation
-- =====================================================

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'practice'
ORDER BY table_name;