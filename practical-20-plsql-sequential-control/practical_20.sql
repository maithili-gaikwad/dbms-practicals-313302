SET SERVEROUTPUT ON;

DECLARE
    v_day NUMBER := 3;
    v_day_name VARCHAR2(20);
BEGIN
    CASE v_day
        WHEN 1 THEN v_day_name := 'Monday';
        WHEN 2 THEN v_day_name := 'Tuesday';
        WHEN 3 THEN v_day_name := 'Wednesday';
        WHEN 4 THEN v_day_name := 'Thursday';
        WHEN 5 THEN v_day_name := 'Friday';
        WHEN 6 THEN v_day_name := 'Saturday';
        WHEN 7 THEN v_day_name := 'Sunday';
        ELSE v_day_name := 'Invalid Day';
    END CASE;
    DBMS_OUTPUT.PUT_LINE('Selected Day: ' || v_day_name);
END;
/

BEGIN
    FOR v_i IN 1..6 LOOP
        IF v_i = 3 THEN
            CONTINUE;
        END IF;
        DBMS_OUTPUT.PUT_LINE('Continue Example Value: ' || v_i);
    END LOOP;
END;
/

DECLARE
    v_num NUMBER := 10;
BEGIN
    IF v_num >= 10 THEN
        GOTO high_value;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Value is less than 10');
    <<high_value>>
    DBMS_OUTPUT.PUT_LINE('Jumped to label high_value with value: ' || v_num);
END;
/
