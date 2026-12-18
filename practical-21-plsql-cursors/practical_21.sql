SET SERVEROUTPUT ON;

CREATE TABLE emp_cursor (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    dept VARCHAR2(30),
    salary NUMBER(10, 2)
);

INSERT INTO emp_cursor VALUES (101, 'Aarav', 'IT', 50000);
INSERT INTO emp_cursor VALUES (102, 'Diya', 'HR', 42000);
INSERT INTO emp_cursor VALUES (103, 'Kabir', 'IT', 62000);
INSERT INTO emp_cursor VALUES (104, 'Meera', 'Finance', 55000);
COMMIT;

BEGIN
    UPDATE emp_cursor SET salary = salary + 2000 WHERE dept = 'IT';
    IF SQL%FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Implicit Cursor - Rows updated: ' || SQL%ROWCOUNT);
    ELSIF SQL%NOTFOUND THEN
        DBMS_OUTPUT.PUT_LINE('Implicit Cursor - No rows updated');
    END IF;
END;
/

DECLARE
    CURSOR c_emp IS SELECT emp_id, emp_name, salary FROM emp_cursor;
    v_id emp_cursor.emp_id%TYPE;
    v_name emp_cursor.emp_name%TYPE;
    v_sal emp_cursor.salary%TYPE;
BEGIN
    OPEN c_emp;
    LOOP
        FETCH c_emp INTO v_id, v_name, v_sal;
        EXIT WHEN c_emp%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_id || ' - ' || v_name || ' - ' || v_sal);
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total rows fetched: ' || c_emp%ROWCOUNT);
    CLOSE c_emp;
END;
/

DECLARE
    CURSOR c_dept_emp(p_dept VARCHAR2) IS
        SELECT emp_name, salary FROM emp_cursor WHERE dept = p_dept;
BEGIN
    FOR rec IN c_dept_emp('IT') LOOP
        DBMS_OUTPUT.PUT_LINE('IT Employee: ' || rec.emp_name || ', Salary: ' || rec.salary);
    END LOOP;
END;
/
