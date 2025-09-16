# Employee Management System (SQL Project)

## 📖 Overview
This project demonstrates **SQL database design and queries** for managing employees, departments, and salary history.  
It showcases SQL skills such as:
- Schema creation (DDL)
- Data insertion and manipulation (DML)
- Joins, Subqueries, Aggregations
- Window functions (RANK, DENSE_RANK, ROW_NUMBER)
- Real-world reporting queries

---

## 🗄️ Database Schema
- **Department** (dept_id, dept_name)  
- **Employee** (emp_id, emp_name, gender, hire_date, dept_id, manager_id, salary)  
- **SalaryHistory** (history_id, emp_id, old_salary, new_salary, change_date)  

---

## 🚀 Example Queries
### Employees with department names
```sql
SELECT e.emp_name, d.dept_name
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id;

