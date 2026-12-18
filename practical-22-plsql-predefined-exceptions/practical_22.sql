SET SERVEROUTPUT ON;

CREATE TABLE emp_exc (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    dept VARCHAR2(30)
);

INSERT INTO emp_exc VALUES (1, 'Rohan', 'IT');
INSERT INTO emp_exc VALUES (2, 'Sneha', 'IT');
COMMIT;

DECLARE
    v_name emp_exc.emp_name%TYPE;
BEGIN
    SELECT emp_name INTO v_name FROM emp_exc WHERE emp_id = 999;
    DBMS_OUTPUT.PUT_LINE(v_name);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: No employee found with given ID');
END;
/

DECLARE
    v_name emp_exc.emp_name%TYPE;
BEGIN
    SELECT emp_name INTO v_name FROM emp_exc WHERE dept = 'IT';
    DBMS_OUTPUT.PUT_LINE(v_name);
EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Error: Query returned more than one row');
END;
/

DECLARE
    v_a NUMBER := 100;
    v_b NUMBER := 0;
    v_res NUMBER;
BEGIN
    v_res := v_a / v_b;
    DBMS_OUTPUT.PUT_LINE(v_res);
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Division by zero is not allowed');
END;
/

BEGIN
    INSERT INTO emp_exc VALUES (1, 'Duplicate User', 'HR');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Error: Duplicate primary key value');
END;
/

DECLARE
    v_num NUMBER(3);
BEGIN
    v_num := TO_NUMBER('ABC');
    DBMS_OUTPUT.PUT_LINE(v_num);
EXCEPTION
    WHEN VALUE_ERROR THEN
        DBMS_OUTPUT.PUT_LINE('Error: Invalid value or conversion error');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected Error: ' || SQLERRM);
END;
/
