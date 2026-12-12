-- Employee Management System (EMS) - CRUD Operations & Reporting Queries
USE ems_db;

-- ==========================================
-- 1. CREATE (Insert New Employee)
-- ==========================================
INSERT INTO employees (first_name, last_name, email, designation, salary, hire_date, dept_id)
VALUES ('Vikram', 'Sen', 'vikram.sen@company.com', 'Junior Java Developer', 46000.00, '2026-08-01', 1);

-- ==========================================
-- 2. READ (Select, Filtering & Joins)
-- ==========================================
-- Fetch all employees
SELECT * FROM employees;

-- Fetch employee details along with their department name (INNER JOIN)
SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.email,
    e.designation,
    e.salary,
    d.dept_name,
    d.location
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

-- Filter employees earning more than 50,000
SELECT first_name, last_name, designation, salary
FROM employees
WHERE salary > 50000.00
ORDER BY salary DESC;

-- ==========================================
-- 3. AGGREGATION & GROUP BY
-- ==========================================
-- Count total employees and average salary per department
SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS total_employees,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- ==========================================
-- 4. UPDATE (Modify Existing Record)
-- ==========================================
UPDATE employees
SET designation = 'Senior Java Developer', salary = 68000.00
WHERE emp_id = 1;

-- ==========================================
-- 5. DELETE (Remove Record)
-- ==========================================
DELETE FROM employees
WHERE emp_id = 6;
