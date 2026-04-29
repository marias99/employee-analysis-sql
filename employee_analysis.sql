USE sql_practice;

-- Employee Analysis Project

-- Section 1: Basic Insights

-- Show all employees with: first_name, department, manager
SELECT e.first_name, e.department, d.manager
FROM employees e
JOIN departments d
ON e.department = d.department;

-- Show employees who do NOT have a valid department
SELECT e.first_name, e.department
FROM employees e
LEFT JOIN departments d
ON e.department = d.department
WHERE d.department IS NULL;

-- Count total employees
SELECT COUNT(*)
FROM employees;

-- Section 2: Department Analysis

-- Show each official department and number of employees
SELECT d.department, COUNT(e.employee_id)
FROM departments d
JOIN employees e 
ON d.department = e.department
GROUP BY d.department;

-- Show each official department and average salary
SELECT d.department, AVG(e.salary)
FROM departments d
JOIN employees e
ON d.department = e.department
GROUP BY d.department;

-- Show official departments with more than 1 employee
SELECT d.department, COUNT(e.employee_id)
FROM departments d
JOIN employees e
ON d.department = e.department
GROUP BY d.department
HAVING COUNT(e.employee_id) > 1;

-- Section 3: Salary Insights

-- Show highest salary per official department
SELECT d.department, MAX(e.salary)
FROM departments d
JOIN employees e
ON d.department = e.department
GROUP BY d.department;

-- Show lowest salary per official department
SELECT d.department, MIN(e.salary)
FROM departments d
JOIN employees e
ON d.department = e.department
GROUP BY d.department;

-- Show average salary only for employees making > 60000
SELECT AVG(e.salary)
FROM employees e
WHERE e.salary > 60000;

-- Section 4: Data Quality

-- Show departments that exist in employees but NOT in departments table
SELECT DISTINCT e.department
FROM employees e
LEFT JOIN departments d
ON e.department = d.department
WHERE d.department IS NULL;

-- Count how many employees have invalid departments
SELECT COUNT(*)
FROM employees e
LEFT JOIN departments d
ON e.department = d.department
WHERE d.department IS NULL;