-- 1) Create user (run as SYS or SYSTEM)
CREATE USER company_user IDENTIFIED BY "123";
GRANT CONNECT, RESOURCE TO company_user;
GRANT CREATE TRIGGER, CREATE PROCEDURE TO company_user;
ALTER USER company_user QUOTA UNLIMITED ON USERS;

-- 2) Create tables (connect as company_user)
CREATE TABLE departments (
    dept_id   NUMBER PRIMARY KEY,
    dept_name VARCHAR2(30)
);

CREATE TABLE employees (
    emp_id    NUMBER PRIMARY KEY,
    emp_name  VARCHAR2(30),
    salary    NUMBER,
    hire_date DATE,
    dept_id   NUMBER REFERENCES departments (dept_id)
);

-- 3) Insert sample data
INSERT INTO departments VALUES (1, 'HR');
INSERT INTO departments VALUES (2, 'IT');
INSERT INTO departments VALUES (3, 'Sales');
INSERT INTO departments VALUES (4, 'Finance');
INSERT INTO departments VALUES (5, 'Marketing');
INSERT INTO departments VALUES (6, 'Support');
INSERT INTO departments VALUES (7, 'Legal');
INSERT INTO departments VALUES (8, 'Security');
INSERT INTO departments VALUES (9, 'Research');
INSERT INTO departments VALUES (10, 'Logistics');

INSERT INTO employees VALUES (1, 'Ahmed',   8000,  DATE '2022-01-10', 1);
INSERT INTO employees VALUES (2, 'Mona',    12000, DATE '2021-03-15', 2);
INSERT INTO employees VALUES (3, 'Omar',    9000,  DATE '2022-06-01', 2);
INSERT INTO employees VALUES (4, 'Sara',    7000,  DATE '2023-02-20', 3);
INSERT INTO employees VALUES (5, 'Youssef', 10000, DATE '2020-09-05', 4);
INSERT INTO employees VALUES (6, 'Nour',    6500,  DATE '2023-07-18', 5);
INSERT INTO employees VALUES (7, 'Hana',    7500,  DATE '2022-11-02', 6);
INSERT INTO employees VALUES (8, 'Karim',   11000, DATE '2019-04-25', 7);
INSERT INTO employees VALUES (9, 'Laila',   9500,  DATE '2021-12-12', 8);
INSERT INTO employees VALUES (10, 'Mostafa', 8500, DATE '2022-08-30', 9);

COMMIT;

-- 4) Select queries
SELECT * FROM departments;
SELECT * FROM employees;

-- 5) Join queries
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

SELECT d.dept_name, e.emp_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id;

-- 6) PL/SQL
SET SERVEROUTPUT ON;

-- Function: total salary of a department
CREATE OR REPLACE FUNCTION get_dept_total_salary (p_dept_id NUMBER)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(salary), 0) INTO v_total
    FROM employees
    WHERE dept_id = p_dept_id;

    RETURN v_total;
END;
/

-- Procedure: raise an employee's salary by a percentage
CREATE OR REPLACE PROCEDURE raise_salary (p_emp_id NUMBER, p_percent NUMBER)
IS
BEGIN
    UPDATE employees
    SET salary = salary + (salary * p_percent / 100)
    WHERE emp_id = p_emp_id;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Salary updated for employee ' || p_emp_id);
END;
/

-- Trigger 1: prevent decreasing salary
CREATE OR REPLACE TRIGGER trg_no_salary_decrease
BEFORE UPDATE OF salary ON employees
FOR EACH ROW
WHEN (NEW.salary < OLD.salary)
BEGIN
    RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be decreased!');
END;
/

-- Trigger 2: default hire_date to today's date if NULL
CREATE OR REPLACE TRIGGER trg_default_hire_date
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF :NEW.hire_date IS NULL THEN
        :NEW.hire_date := SYSDATE;
    END IF;
END;
/

-- Cursor: print each employee with their department and salary
DECLARE
    CURSOR c_emp IS
        SELECT e.emp_name, e.salary, d.dept_name
        FROM employees e
        JOIN departments d ON e.dept_id = d.dept_id;
BEGIN
    FOR r IN c_emp LOOP
        DBMS_OUTPUT.PUT_LINE(r.emp_name || ' - ' || r.dept_name || ' - ' || r.salary);
    END LOOP;
END;
/

-- 7) Testing
SELECT get_dept_total_salary(2) AS it_total_salary FROM dual;

SELECT emp_name, salary FROM employees WHERE emp_id = 1;
EXEC raise_salary(1, 10);
SELECT emp_name, salary FROM employees WHERE emp_id = 1;

-- Trigger 1 test (expected error: ORA-20001)
UPDATE employees SET salary = 1000 WHERE emp_id = 1;

-- Trigger 2 test (hire_date defaults to SYSDATE)
INSERT INTO employees (emp_id, emp_name, salary, dept_id) VALUES (11, 'Test', 5000, 10);
SELECT * FROM employees WHERE emp_id = 11;
```[cite: 2, 3, 4]