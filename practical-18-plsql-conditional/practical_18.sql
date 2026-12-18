SET SERVEROUTPUT ON;

DECLARE
    v_num NUMBER := 15;
BEGIN
    IF v_num > 0 THEN
        DBMS_OUTPUT.PUT_LINE(v_num || ' is positive');
    END IF;
END;
/

DECLARE
    v_num NUMBER := 24;
BEGIN
    IF MOD(v_num, 2) = 0 THEN
        DBMS_OUTPUT.PUT_LINE(v_num || ' is even');
    ELSE
        DBMS_OUTPUT.PUT_LINE(v_num || ' is odd');
    END IF;
END;
/

DECLARE
    v_age NUMBER := 22;
    v_citizen VARCHAR2(3) := 'YES';
BEGIN
    IF v_age >= 18 THEN
        IF v_citizen = 'YES' THEN
            DBMS_OUTPUT.PUT_LINE('Eligible to vote');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Not eligible due to citizenship');
        END IF;
    ELSE
        DBMS_OUTPUT.PUT_LINE('Not eligible due to age');
    END IF;
END;
/

DECLARE
    v_marks NUMBER := 78;
BEGIN
    IF v_marks >= 75 THEN
        DBMS_OUTPUT.PUT_LINE('Grade: Distinction');
    ELSIF v_marks >= 60 THEN
        DBMS_OUTPUT.PUT_LINE('Grade: First Class');
    ELSIF v_marks >= 40 THEN
        DBMS_OUTPUT.PUT_LINE('Grade: Pass');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Grade: Fail');
    END IF;
END;
/
