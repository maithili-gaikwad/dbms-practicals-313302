CREATE TABLE project_records (
    proj_id NUMBER(5) PRIMARY KEY,
    proj_name VARCHAR2(60) NOT NULL,
    budget NUMBER(12, 2)
);

INSERT INTO project_records VALUES (1, 'Library Automation', 150000);
INSERT INTO project_records VALUES (2, 'Student Portal', 250000);
COMMIT;

CREATE USER db_analyst IDENTIFIED BY analyst123
DEFAULT TABLESPACE USERS
QUOTA 10M ON USERS;

CREATE USER db_viewer IDENTIFIED BY viewer123;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO db_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_records TO db_analyst;

GRANT CREATE SESSION TO db_viewer;
GRANT SELECT ON project_records TO db_viewer;

ALTER USER db_viewer IDENTIFIED BY viewer456;

REVOKE INSERT, UPDATE, DELETE ON project_records FROM db_analyst;
REVOKE CREATE TABLE, CREATE VIEW FROM db_analyst;
REVOKE SELECT ON project_records FROM db_viewer;
REVOKE CREATE SESSION FROM db_viewer;

DROP USER db_analyst CASCADE;
DROP USER db_viewer CASCADE;
