SET SERVEROUTPUT ON;

CREATE TABLE emp_proc (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    salary NUMBER(10, 2)
);

CREATE OR REPLACE PROCEDURE add_employee (
    p_id IN NUMBER,
    p_name IN VARCHAR2,
    p_sal IN NUMBER
) IS
BEGIN
    INSERT INTO emp_proc VALUES (p_id, p_name, p_sal);
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Employee inserted: ' || p_name);
END;
/

CREATE OR REPLACE PROCEDURE get_employee_salary (
    p_id IN NUMBER,
    p_sal OUT NUMBER
) IS
BEGIN
    SELECT salary INTO p_sal FROM emp_proc WHERE emp_id = p_id;
END;
/

CREATE OR REPLACE PROCEDURE apply_bonus (
    p_id IN NUMBER,
    p_amount IN OUT NUMBER
) IS
BEGIN
    UPDATE emp_proc SET salary = salary + p_amount WHERE emp_id = p_id;
    SELECT salary INTO p_amount FROM emp_proc WHERE emp_id = p_id;
    COMMIT;
END;
/

BEGIN
    add_employee(101, 'Anjali Deshmukh', 48000);
    add_employee(102, 'Pratik Jadhav', 56000);
END;
/

DECLARE
    v_salary NUMBER;
    v_bonus_or_new_sal NUMBER := 4000;
BEGIN
    get_employee_salary(101, v_salary);
    DBMS_OUTPUT.PUT_LINE('Current Salary of 101: ' || v_salary);

    apply_bonus(101, v_bonus_or_new_sal);
    DBMS_OUTPUT.PUT_LINE('Updated Salary of 101: ' || v_bonus_or_new_sal);
END;
/

DROP PROCEDURE add_employee;
DROP PROCEDURE get_employee_salary;
DROP PROCEDURE apply_bonus;
