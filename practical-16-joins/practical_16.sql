CREATE TABLE dept_join (
    dept_id NUMBER(4) PRIMARY KEY,
    dept_name VARCHAR2(40)
);

CREATE TABLE emp_join (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    dept_id NUMBER(4)
);

INSERT INTO dept_join VALUES (10, 'Computer');
INSERT INTO dept_join VALUES (20, 'Mechanical');
INSERT INTO dept_join VALUES (30, 'Civil');
INSERT INTO dept_join VALUES (40, 'Electrical');

INSERT INTO emp_join VALUES (101, 'Omkar', 10);
INSERT INTO emp_join VALUES (102, 'Riya', 20);
INSERT INTO emp_join VALUES (103, 'Sahil', 10);
INSERT INTO emp_join VALUES (104, 'Nisha', NULL);
INSERT INTO emp_join VALUES (105, 'Pranav', 50);
COMMIT;

SELECT e.emp_id, e.emp_name, d.dept_name
FROM emp_join e
INNER JOIN dept_join d
ON e.dept_id = d.dept_id;

SELECT e.emp_id, e.emp_name, d.dept_name
FROM emp_join e
LEFT OUTER JOIN dept_join d
ON e.dept_id = d.dept_id;

SELECT e.emp_id, e.emp_name, d.dept_name
FROM emp_join e
RIGHT OUTER JOIN dept_join d
ON e.dept_id = d.dept_id;

SELECT e.emp_id, e.emp_name, d.dept_name
FROM emp_join e
FULL OUTER JOIN dept_join d
ON e.dept_id = d.dept_id;
