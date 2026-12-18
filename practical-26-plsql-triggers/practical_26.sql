SET SERVEROUTPUT ON;

CREATE TABLE emp_trig (
    emp_id NUMBER(5) PRIMARY KEY,
    emp_name VARCHAR2(50),
    salary NUMBER(10, 2)
);

CREATE TABLE emp_audit (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    emp_id NUMBER(5),
    action_type VARCHAR2(10),
    old_salary NUMBER(10, 2),
    new_salary NUMBER(10, 2),
    changed_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

CREATE OR REPLACE TRIGGER trg_emp_validate
BEFORE INSERT OR UPDATE ON emp_trig
FOR EACH ROW
BEGIN
    :NEW.emp_name := UPPER(:NEW.emp_name);
    IF :NEW.salary < 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Salary cannot be negative');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_emp_audit
AFTER INSERT OR UPDATE OR DELETE ON emp_trig
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO emp_audit (emp_id, action_type, old_salary, new_salary)
        VALUES (:NEW.emp_id, 'INSERT', NULL, :NEW.salary);
    ELSIF UPDATING THEN
        INSERT INTO emp_audit (emp_id, action_type, old_salary, new_salary)
        VALUES (:NEW.emp_id, 'UPDATE', :OLD.salary, :NEW.salary);
    ELSIF DELETING THEN
        INSERT INTO emp_audit (emp_id, action_type, old_salary, new_salary)
        VALUES (:OLD.emp_id, 'DELETE', :OLD.salary, NULL);
    END IF;
END;
/

INSERT INTO emp_trig VALUES (101, 'siddhi patil', 50000);
UPDATE emp_trig SET salary = 58000 WHERE emp_id = 101;
DELETE FROM emp_trig WHERE emp_id = 101;
COMMIT;

SELECT * FROM emp_audit;

ALTER TRIGGER trg_emp_audit DISABLE;
ALTER TRIGGER trg_emp_audit ENABLE;

DROP TRIGGER trg_emp_validate;
DROP TRIGGER trg_emp_audit;
