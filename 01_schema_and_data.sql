-- Employee Management System (EMS) - Database Schema & Sample Data
CREATE DATABASE IF NOT EXISTS ems_db;
USE ems_db;

-- 1. Departments Table
CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100) NOT NULL
);

-- 2. Employees Table
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    designation VARCHAR(80) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE SET NULL
);

-- Insert Sample Departments
INSERT INTO departments (dept_name, location) VALUES
('Software Development', 'Kolkata'),
('Quality Assurance', 'Bengaluru'),
('Human Resources', 'Pune'),
('IT Support', 'Hyderabad');

-- Insert Sample Employees
INSERT INTO employees (first_name, last_name, email, designation, salary, hire_date, dept_id) VALUES
('Anusha', 'Ghosh', 'anusha.ghosh@company.com', 'Java Full Stack Developer', 55000.00, '2026-07-01', 1),
('Rohan', 'Sharma', 'rohan.sharma@company.com', 'Backend Engineer', 62000.00, '2025-11-15', 1),
('Priya', 'Das', 'priya.das@company.com', 'QA Analyst', 48000.00, '2026-01-10', 2),
('Amit', 'Verma', 'amit.verma@company.com', 'HR Executive', 45000.00, '2025-08-20', 3),
('Sneha', 'Roy', 'sneha.roy@company.com', 'System Administrator', 50000.00, '2026-03-05', 4);
