-- Basic employee queries

-- 1. List all employees with their department
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    e.job_title,
    d.department_name,
    e.salary
FROM employees AS e
JOIN departments AS d ON d.department_id = e.department_id
ORDER BY e.employee_id;

-- 2. Find employees earning more than 75,000
SELECT first_name, last_name, job_title, salary
FROM employees
WHERE salary > 75000
ORDER BY salary DESC;

-- 3. Find employees hired in or after 2022
SELECT first_name, last_name, hire_date, department_id
FROM employees
WHERE hire_date >= '2022-01-01'
ORDER BY hire_date;

-- 4. List employees with their direct managers
SELECT
    worker.first_name || ' ' || worker.last_name AS employee_name,
    worker.job_title,
    manager.first_name || ' ' || manager.last_name AS manager_name
FROM employees AS worker
LEFT JOIN employees AS manager ON manager.employee_id = worker.manager_id;
