SELECT UPPER('database management system') AS upper_str FROM dual;

SELECT LOWER('ORACLE SQL PRACTICAL') AS lower_str FROM dual;

SELECT INITCAP('database management system') AS initcap_str FROM dual;

SELECT LENGTH('Oracle Database') AS str_len FROM dual;

SELECT CONCAT('Database ', 'System') AS concat_str FROM dual;

SELECT SUBSTR('Database Management', 1, 8) AS sub_str FROM dual;

SELECT INSTR('Database Management', 'Manage') AS pos_str FROM dual;

SELECT LPAD('DBMS', 10, '*') AS lpad_str FROM dual;

SELECT RPAD('DBMS', 10, '*') AS rpad_str FROM dual;

SELECT LTRIM('   Oracle SQL') AS ltrim_str FROM dual;

SELECT RTRIM('Oracle SQL   ') AS rtrim_str FROM dual;

SELECT TRIM('#' FROM '###SQL###') AS trim_str FROM dual;

SELECT REPLACE('Java Programming', 'Java', 'PL/SQL') AS replaced_str FROM dual;

SELECT TRANSLATE('12345', '123', 'ABC') AS translated_str FROM dual;

SELECT ASCII('A') AS ascii_val, CHR(65) AS char_val FROM dual;
