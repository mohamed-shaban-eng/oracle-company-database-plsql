# Company Database Management System (Oracle SQL & PL/SQL)

A relational database project implemented using **Oracle SQL** and **PL/SQL** in **Oracle SQL Developer**. It models a company's departments and employees and demonstrates core database programming concepts including user creation, DDL/DML, joins, stored functions, procedures, triggers, and cursors.[cite: 2, 3, 5]

---

## 📌 Project Overview

- **Database Schema:** `departments` and `employees` with primary and foreign key constraints.
- **User & Privileges:** Created a dedicated user (`company_user`) with `CONNECT`, `RESOURCE`, `CREATE TRIGGER`, `CREATE PROCEDURE`, and unlimited quota on `USERS`.[cite: 2]
- **Sample Data:** Populated each table with 10 records covering various departments (HR, IT, Sales, Finance, etc.).[cite: 2, 6]
- **Queries & Joins:** Basic `SELECT` queries, `INNER JOIN`, and `LEFT JOIN` to link employees with their departments.[cite: 2]
- **PL/SQL Objects:**
  - **Function** (`get_dept_total_salary`): Calculates the total salary for a given department ID using `NVL(SUM(salary), 0)`.
  - **Procedure** (`raise_salary`): Increases an employee's salary by a given percentage and commits the change.[cite: 3]
  - **Trigger 1** (`trg_no_salary_decrease`): Prevents decreasing an employee's salary (`RAISE_APPLICATION_ERROR(-20001, ...)`).[cite: 3]
  - **Trigger 2** (`trg_default_hire_date`): Automatically sets `hire_date` to `SYSDATE` if left `NULL` during insertion.[cite: 3]
  - **Cursor** (`c_emp`): Loops through employees and prints each employee's name, department, and salary via `DBMS_OUTPUT`.[cite: 3]

---

## 🗂️ Repository Structure

```text
oracle-company-database-plsql/
├── sql/
│   └── company_database.sql
├── docs/
│   └── Database-1-project.pdf
└── README.md