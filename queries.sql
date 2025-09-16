-- 1. List employees with department names
SELECT e.emp_name, d.dept_name
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id;

-- 2. Employees earning above department average
SELECT e.emp_name, e.salary, e.dept_id
FROM Employee e
JOIN (
   SELECT dept_id, AVG(salary) AS avg_sal
   FROM Employee
   GROUP BY dept_id
) t ON e.dept_id = t.dept_id
WHERE e.salary > t.avg_sal;

-- 3. Find 2nd highest salary
SELECT MAX(salary) 
FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);

-- 4. Manager and direct reports
SELECT m.emp_name AS Manager, e.emp_name AS Employee
FROM Employee e
JOIN Employee m ON e.manager_id = m.emp_id;

-- 5. Salary history for employees
SELECT e.emp_name, sh.old_salary, sh.new_salary, sh.change_date
FROM SalaryHistory sh
JOIN Employee e ON sh.emp_id = e.emp_id;

-- 6. Departments with more than 2 employees
SELECT d.dept_name, COUNT(*) AS emp_count
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING COUNT(*) > 2;

-- 7. Top 2 salaries per department
SELECT emp_name, dept_id, salary
FROM (
   SELECT emp_name, dept_id, salary,
          DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk
   FROM Employee
) t
WHERE rnk <= 2;


-- Employees earning above department average
SELECT e.emp_name, e.salary, e.dept_id
FROM Employee e
JOIN (
   SELECT dept_id, AVG(salary) AS avg_sal
   FROM Employee
   GROUP BY dept_id
) t ON e.dept_id = t.dept_id
WHERE e.salary > t.avg_sal;


--Manager and direct reports
SELECT m.emp_name AS Manager, e.emp_name AS Employee
FROM Employee e
JOIN Employee m ON e.manager_id = m.emp_id;