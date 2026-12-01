-- Employee Management System Database Schema

CREATE DATABASE IF NOT EXISTS employee_management;
USE employee_management;


-- Drop existing tables if they exist
DROP TABLE IF EXISTS employees;



-- employee table
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_ssn VARCHAR(11) NOT NULL UNIQUE,
    employee_name VARCHAR(100) NOT NULL,
    employee_jobTitle VARCHAR(100) NOT NULL,
    employee_division VARCHAR(100) NOT NULL,
    employee_salary DECIMAL(10, 2) NOT NULL CHECK (employee_salary >= 0)
);

-- sample data

INSERT INTO employees (employee_ssn, employee_name, employee_jobTitle, employee_division, employee_salary)
VALUES
('123-45-6789', 'John Doe', 'Software Engineer', 'IT', 75000.00),
('987-65-4321', 'Jane Smith', 'HR Manager', 'HR', 85000.00),
('555-66-7777', 'Alice Johnson', 'Marketing Specialist', 'Marketing', 60000.00);

SELECT * FROM employees;