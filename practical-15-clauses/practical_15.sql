CREATE TABLE staff_clauses (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    dept_name VARCHAR2(30),
    salary NUMBER(10, 2)
);

INSERT INTO staff_clauses VALUES (101, 'Aakash', 'IT', 65000);
INSERT INTO staff_clauses VALUES (102, 'Bhavna', 'HR', 42000);
INSERT INTO staff_clauses VALUES (103, 'Chetan', 'IT', 72000);
INSERT INTO staff_clauses VALUES (104, 'Deepa', 'Finance', 55000);
INSERT INTO staff_clauses VALUES (105, 'Esha', 'IT', 58000);
INSERT INTO staff_clauses VALUES (106, 'Farhan', 'Finance', 62000);
INSERT INTO staff_clauses VALUES (107, 'Gauri', 'HR', 48000);
COMMIT;

SELECT * FROM staff_clauses WHERE salary >= 55000;

SELECT dept_name, COUNT(*) AS emp_count, AVG(salary) AS avg_salary
FROM staff_clauses
GROUP BY dept_name;

SELECT dept_name, SUM(salary) AS total_salary
FROM staff_clauses
GROUP BY dept_name
HAVING SUM(salary) > 100000;

SELECT emp_id, emp_name, dept_name, salary
FROM staff_clauses
ORDER BY salary DESC;

SELECT dept_name, COUNT(*) AS high_earners, AVG(salary) AS avg_salary
FROM staff_clauses
WHERE salary >= 45000
GROUP BY dept_name
HAVING COUNT(*) >= 2
ORDER BY avg_salary DESC;
