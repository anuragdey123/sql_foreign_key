# SQL Foreign Key Relationship Demo

This project demonstrates a simple database schema with a foreign key relationship between two tables: `departments` and `employees`.

## Project Structure

```
sql_foreign_key/
├── scripts/
│   └── foreign_key_db.sql    # Database schema and sample data
├── queries/
│   └── join_query.sql        # Example JOIN query
└── README.md                 # This file
```

## Setup Instructions

1. Make sure you have MySQL installed on your system

2. Create the database and tables:
   ```bash
   mysql -u root -p < scripts/foreign_key_db.sql
   ```
   (You'll be prompted for your MySQL root password)

3. Run the JOIN query to see the relationship in action:
   ```bash
   mysql -u root -p company_db < queries/join_query.sql
   ```

## Database Schema

### Tables
1. **departments**
   - `dept_id` (Primary Key)
   - `dept_name`
   - `location`

2. **employees**
   - `emp_id` (Primary Key)
   - `emp_name`
   - `salary`
   - `dept_id` (Foreign Key referencing departments.dept_id)
   - `hire_date`

## Example Query

```sql
-- Get all employees with their department details
SELECT e.emp_id, e.emp_name, e.salary, e.hire_date, d.dept_name, d.location
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
ORDER BY d.dept_name, e.emp_name;
```
