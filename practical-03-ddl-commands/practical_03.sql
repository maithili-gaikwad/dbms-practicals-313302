CREATE TABLE dept_master (
    dept_no NUMBER(4) CONSTRAINT pk_dept_master PRIMARY KEY,
    dept_name VARCHAR2(40) CONSTRAINT nn_dept_name NOT NULL CONSTRAINT uq_dept_name UNIQUE,
    location VARCHAR2(40)
);

CREATE TABLE emp_master (
    emp_id NUMBER(6) CONSTRAINT pk_emp_master PRIMARY KEY,
    emp_name VARCHAR2(50) CONSTRAINT nn_emp_name NOT NULL,
    email VARCHAR2(80) CONSTRAINT uq_emp_email UNIQUE,
    salary NUMBER(10, 2) CONSTRAINT chk_emp_salary CHECK (salary >= 10000),
    dept_no NUMBER(4),
    CONSTRAINT fk_emp_dept FOREIGN KEY (dept_no) REFERENCES dept_master(dept_no)
);

ALTER TABLE emp_master ADD (phone VARCHAR2(15), hire_date DATE);

ALTER TABLE emp_master MODIFY (emp_name VARCHAR2(80));

ALTER TABLE emp_master RENAME COLUMN phone TO mobile_no;

ALTER TABLE emp_master DROP COLUMN mobile_no;

RENAME emp_master TO employee_records;

INSERT INTO dept_master VALUES (10, 'Computer Engineering', 'Pune');
INSERT INTO employee_records VALUES (101, 'Aarav Patil', 'aarav@example.com', 45000, 10, SYSDATE);

TRUNCATE TABLE employee_records;

DROP TABLE employee_records;
DROP TABLE dept_master;
