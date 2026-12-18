SET SERVEROUTPUT ON;

DECLARE
    v_i NUMBER := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Basic Loop: ' || v_i);
        v_i := v_i + 1;
        IF v_i > 5 THEN
            EXIT;
        END IF;
    END LOOP;
END;
/

DECLARE
    v_count NUMBER := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Do-While Style Loop: ' || v_count);
        v_count := v_count + 1;
        EXIT WHEN v_count > 5;
    END LOOP;
END;
/

DECLARE
    v_n NUMBER := 1;
BEGIN
    WHILE v_n <= 5 LOOP
        DBMS_OUTPUT.PUT_LINE('While Loop: ' || v_n);
        v_n := v_n + 1;
    END LOOP;
END;
/

BEGIN
    FOR v_k IN 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('For Loop: ' || v_k);
    END LOOP;

    FOR v_r IN REVERSE 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('Reverse For Loop: ' || v_r);
    END LOOP;
END;
/
