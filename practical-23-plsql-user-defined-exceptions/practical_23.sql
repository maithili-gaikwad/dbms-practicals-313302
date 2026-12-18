SET SERVEROUTPUT ON;

DECLARE
    v_age NUMBER := 15;
    e_invalid_age EXCEPTION;
BEGIN
    IF v_age < 18 THEN
        RAISE e_invalid_age;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Registration successful for age: ' || v_age);
EXCEPTION
    WHEN e_invalid_age THEN
        DBMS_OUTPUT.PUT_LINE('User-Defined Exception: Age must be at least 18');
END;
/

CREATE TABLE account_exc (
    acc_no NUMBER(6) PRIMARY KEY,
    balance NUMBER(10, 2)
);

INSERT INTO account_exc VALUES (5001, 3000);
COMMIT;

DECLARE
    v_acc_no NUMBER := 5001;
    v_withdraw NUMBER := 5000;
    v_balance NUMBER;
    e_insufficient_balance EXCEPTION;
BEGIN
    SELECT balance INTO v_balance FROM account_exc WHERE acc_no = v_acc_no;
    IF v_withdraw > v_balance THEN
        RAISE e_insufficient_balance;
    END IF;
    UPDATE account_exc SET balance = balance - v_withdraw WHERE acc_no = v_acc_no;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Withdrawal successful');
EXCEPTION
    WHEN e_insufficient_balance THEN
        DBMS_OUTPUT.PUT_LINE('User-Defined Exception: Insufficient balance (' || v_balance || ')');
END;
/

DECLARE
    v_salary NUMBER := -5000;
BEGIN
    IF v_salary <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary must be greater than zero');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE || ' - ' || SQLERRM);
END;
/
