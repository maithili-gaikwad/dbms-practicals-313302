CREATE TABLE student_dcl (
    roll_no NUMBER(5) PRIMARY KEY,
    student_name VARCHAR2(50) NOT NULL,
    marks NUMBER(5, 2)
);

INSERT INTO student_dcl VALUES (1, 'Ananya Sharma', 88.50);
INSERT INTO student_dcl VALUES (2, 'Kabir Verma', 76.00);
COMMIT;

CREATE USER lab_user IDENTIFIED BY labpass123;

GRANT CREATE SESSION TO lab_user;
GRANT SELECT, INSERT, UPDATE ON student_dcl TO lab_user;
GRANT SELECT ON student_dcl TO lab_user WITH GRANT OPTION;

REVOKE INSERT, UPDATE ON student_dcl FROM lab_user;
REVOKE SELECT ON student_dcl FROM lab_user;
REVOKE CREATE SESSION FROM lab_user;

DROP USER lab_user;
