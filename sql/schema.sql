-- ============================================
-- Employee Registration Database Setup
-- ============================================

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS employee_db;

-- Step 2: Use the database
USE employee_db;

-- Step 3: Create the employee table
CREATE TABLE IF NOT EXISTS employee (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    phone       VARCHAR(15),
    department  VARCHAR(50),
    designation VARCHAR(50),
    salary      DECIMAL(10,2),
    date_joined DATE,
    address     VARCHAR(255),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 4: Insert sample data (optional)
INSERT INTO employee (first_name, last_name, email, phone, department, designation, salary, date_joined, address)
VALUES
    ('Rahul',   'Sharma',   'rahul.sharma@example.com',   '9876543210', 'Engineering',  'Software Engineer',   75000.00, '2024-01-15', 'Pune, Maharashtra'),
    ('Priya',   'Desai',    'priya.desai@example.com',    '9876543211', 'HR',           'HR Manager',          65000.00, '2023-06-20', 'Mumbai, Maharashtra'),
    ('Amit',    'Patel',    'amit.patel@example.com',     '9876543212', 'Finance',      'Financial Analyst',   60000.00, '2024-03-10', 'Ahmedabad, Gujarat');
