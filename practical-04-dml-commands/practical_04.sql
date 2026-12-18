CREATE TABLE department_dml (
    dept_id NUMBER(4) PRIMARY KEY,
    dept_name VARCHAR2(40) NOT NULL UNIQUE
);

CREATE TABLE employee_dml (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50) NOT NULL,
    designation VARCHAR2(30),
    salary NUMBER(10, 2) CHECK (salary > 0),
    dept_id NUMBER(4) REFERENCES department_dml(dept_id)
);

INSERT INTO department_dml VALUES (10, 'Development');
INSERT INTO department_dml VALUES (20, 'Testing');
INSERT INTO department_dml VALUES (30, 'Human Resources');

INSERT INTO employee_dml (emp_id, emp_name, designation, salary, dept_id) VALUES (101, 'Rohan Deshmukh', 'Software Engineer', 55000, 10);
INSERT INTO employee_dml (emp_id, emp_name, designation, salary, dept_id) VALUES (102, 'Sneha Kulkarni', 'QA Analyst', 48000, 20);
INSERT INTO employee_dml (emp_id, emp_name, designation, salary, dept_id) VALUES (103, 'Priya Joshi', 'HR Executive', 42000, 30);
INSERT INTO employee_dml (emp_id, emp_name, designation, salary, dept_id) VALUES (104, 'Vikram Shah', 'Senior Developer', 72000, 10);

SELECT * FROM department_dml;
SELECT * FROM employee_dml;
SELECT emp_id, emp_name, salary FROM employee_dml WHERE dept_id = 10;

UPDATE employee_dml SET salary = salary + 5000 WHERE emp_id = 102;
UPDATE employee_dml SET designation = 'Lead Developer', salary = 80000 WHERE emp_id = 104;

SELECT * FROM employee_dml;

DELETE FROM employee_dml WHERE emp_id = 103;

SELECT * FROM employee_dml;
