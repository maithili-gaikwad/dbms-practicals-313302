CREATE TABLE emp_salary (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    basic_sal NUMBER(10, 2),
    hra NUMBER(10, 2),
    deduction NUMBER(10, 2)
);

INSERT INTO emp_salary VALUES (101, 'Neha More', 30000, 6000, 2500);
INSERT INTO emp_salary VALUES (102, 'Amit Pawar', 45000, 9000, 3500);
INSERT INTO emp_salary VALUES (103, 'Pooja Gokhale', 52000, 10400, 4000);
COMMIT;

SELECT emp_id, emp_name, basic_sal + hra AS gross_salary FROM emp_salary;

SELECT emp_id, emp_name, (basic_sal + hra) - deduction AS net_salary FROM emp_salary;

SELECT emp_id, emp_name, basic_sal * 12 AS annual_basic FROM emp_salary;

SELECT emp_id, emp_name, basic_sal / 30 AS daily_wage FROM emp_salary;

SELECT emp_id, emp_name, basic_sal + (basic_sal * 0.10) AS incremented_salary FROM emp_salary;
