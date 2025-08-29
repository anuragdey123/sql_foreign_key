-- Create departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- Create employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    department_id INT,
    hire_date DATE NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Insert sample departments
INSERT INTO departments (department_name, location) VALUES
('Engineering', 'Building A'),
('Marketing', 'Building B'),
('Sales', 'Building C'),
('HR', 'Building A');

-- Insert sample employees
INSERT INTO employees (name, salary, department_id, hire_date) VALUES
('Robert Chen', 88000.00, 1, '2020-05-15'),
('Priya Patel', 82000.00, 1, '2021-02-20'),
('Carlos Rodriguez', 95000.00, 2, '2019-11-10'),
('Aisha Khan', 87000.00, 3, '2022-03-01'),
('James Wilson', 81000.00, 4, '2021-07-15'),
('Mei Lin', 97000.00, 1, '2018-09-05');
