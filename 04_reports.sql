-- Aggregate reports and reusable views

-- Department salary summary
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    ROUND(AVG(e.salary), 2) AS average_salary,
    SUM(e.salary) AS total_salary
FROM departments AS d
LEFT JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY average_salary DESC;

-- Employees per department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments AS d
LEFT JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC, d.department_name;

-- Reusable view containing employee details
CREATE VIEW IF NOT EXISTS employee_directory AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    e.email,
    e.job_title,
    e.salary,
    e.hire_date,
    d.department_name,
    d.location
FROM employees AS e
JOIN departments AS d ON d.department_id = e.department_id;

-- Use the view
SELECT * FROM employee_directory
ORDER BY employee_name;
