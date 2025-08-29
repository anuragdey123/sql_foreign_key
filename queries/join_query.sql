-- Query to demonstrate foreign key relationship using INNER JOIN
SELECT 
    e.emp_id,
    e.emp_name,
    e.salary,
    e.hire_date,
    d.dept_name,
    d.location
FROM 
    employees e
INNER JOIN 
    departments d ON e.dept_id = d.dept_id
ORDER BY 
    d.dept_name, e.emp_name;
