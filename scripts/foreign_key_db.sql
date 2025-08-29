-- Create the database
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- Create departments table
CREATE TABLE IF NOT EXISTS departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(100)
);

-- Create employees table with foreign key
CREATE TABLE IF NOT EXISTS employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2),
    dept_id INT,
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Insert sample departments
INSERT INTO departments (dept_name, location) VALUES
('Engineering', 'Building A'),
('Marketing', 'Building B'),
('Sales', 'Building C'),
('HR', 'Building A');

-- Insert sample employees
INSERT INTO employees (emp_name, salary, dept_id, hire_date) VALUES
('John Smith', 85000.00, 1, '2020-05-15'),
('Sarah Johnson', 75000.00, 1, '2021-03-20'),
('Michael Brown', 90000.00, 2, '2019-11-10'),
('Emily Davis', 82000.00, 3, '2022-01-05'),
('Robert Wilson', 78000.00, 4, '2021-07-15'),
('Jennifer Lee', 95000.00, 1, '2018-09-22');
