-- Sample data for the employee management database

INSERT INTO departments (department_id, department_name, location) VALUES
    (1, 'Engineering', 'Bangalore'),
    (2, 'Human Resources', 'Mumbai'),
    (3, 'Finance', 'Chennai'),
    (4, 'Marketing', 'Hyderabad');

INSERT INTO employees (
    employee_id, first_name, last_name, email, job_title,
    salary, hire_date, department_id, manager_id
) VALUES
    (1, 'Aarav', 'Sharma', 'aarav.sharma@example.com', 'Engineering Manager', 120000, '2020-01-15', 1, NULL),
    (2, 'Diya', 'Patel', 'diya.patel@example.com', 'Software Engineer', 85000, '2021-06-10', 1, 1),
    (3, 'Kabir', 'Singh', 'kabir.singh@example.com', 'Software Engineer', 80000, '2022-03-20', 1, 1),
    (4, 'Meera', 'Reddy', 'meera.reddy@example.com', 'HR Manager', 95000, '2019-09-01', 2, NULL),
    (5, 'Arjun', 'Nair', 'arjun.nair@example.com', 'Recruiter', 65000, '2023-02-15', 2, 4),
    (6, 'Isha', 'Kapoor', 'isha.kapoor@example.com', 'Finance Manager', 105000, '2020-07-12', 3, NULL),
    (7, 'Rohan', 'Mehta', 'rohan.mehta@example.com', 'Accountant', 70000, '2022-11-05', 3, 6),
    (8, 'Ananya', 'Iyer', 'ananya.iyer@example.com', 'Marketing Manager', 98000, '2019-05-18', 4, NULL),
    (9, 'Vivaan', 'Das', 'vivaan.das@example.com', 'Marketing Executive', 62000, '2024-01-08', 4, 8);
