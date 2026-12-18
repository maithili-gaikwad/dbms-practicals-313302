CREATE TABLE emp_logic (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    dept VARCHAR2(30),
    city VARCHAR2(30),
    salary NUMBER(10, 2)
);

INSERT INTO emp_logic VALUES (1, 'Karan Mehta', 'IT', 'Pune', 60000);
INSERT INTO emp_logic VALUES (2, 'Divya Iyer', 'HR', 'Mumbai', 45000);
INSERT INTO emp_logic VALUES (3, 'Suresh Kale', 'IT', 'Mumbai', 75000);
INSERT INTO emp_logic VALUES (4, 'Ritu Sharma', 'Finance', 'Nagpur', 52000);
INSERT INTO emp_logic VALUES (5, 'Nikhil Bhosale', 'IT', 'Pune', 38000);
COMMIT;

SELECT * FROM emp_logic WHERE dept = 'IT' AND salary > 50000;

SELECT * FROM emp_logic WHERE city = 'Pune' OR city = 'Nagpur';

SELECT * FROM emp_logic WHERE NOT dept = 'HR';

SELECT * FROM emp_logic WHERE (dept = 'IT' OR dept = 'Finance') AND NOT city = 'Mumbai';

SELECT * FROM emp_logic WHERE salary BETWEEN 45000 AND 65000;

SELECT * FROM emp_logic WHERE city IN ('Pune', 'Mumbai') AND salary >= 50000;
