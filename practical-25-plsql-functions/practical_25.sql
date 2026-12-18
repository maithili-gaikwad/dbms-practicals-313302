SET SERVEROUTPUT ON;

CREATE TABLE emp_func (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    monthly_sal NUMBER(10, 2)
);

INSERT INTO emp_func VALUES (101, 'Neha Patil', 45000);
INSERT INTO emp_func VALUES (102, 'Rahul Kulkarni', 60000);
COMMIT;

CREATE OR REPLACE FUNCTION calc_annual_salary (
    p_emp_id IN NUMBER
) RETURN NUMBER IS
    v_monthly NUMBER;
BEGIN
    SELECT monthly_sal INTO v_monthly FROM emp_func WHERE emp_id = p_emp_id;
    RETURN v_monthly * 12;
END;
/

CREATE OR REPLACE FUNCTION calc_factorial (
    p_n IN NUMBER
) RETURN NUMBER IS
    v_fact NUMBER := 1;
BEGIN
    FOR i IN 1..p_n LOOP
        v_fact := v_fact * i;
    END LOOP;
    RETURN v_fact;
END;
/

SELECT emp_id, emp_name, calc_annual_salary(emp_id) AS annual_salary FROM emp_func;

SELECT calc_factorial(5) AS factorial_of_5 FROM dual;

DECLARE
    v_ann_sal NUMBER;
BEGIN
    v_ann_sal := calc_annual_salary(102);
    DBMS_OUTPUT.PUT_LINE('Annual Salary of Employee 102: ' || v_ann_sal);
END;
/

DROP FUNCTION calc_annual_salary;
DROP FUNCTION calc_factorial;
