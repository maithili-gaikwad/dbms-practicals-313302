CREATE USER college_db IDENTIFIED BY college123;
GRANT CONNECT, RESOURCE TO college_db;
ALTER USER college_db QUOTA UNLIMITED ON USERS;

ALTER SESSION SET CURRENT_SCHEMA = college_db;

CREATE TABLE department (
    dept_id NUMBER(5),
    dept_name VARCHAR2(50) NOT NULL,
    hod_name VARCHAR2(50)
);

ALTER TABLE department ADD CONSTRAINT pk_department PRIMARY KEY (dept_id);

CREATE TABLE student (
    student_id NUMBER(6),
    first_name VARCHAR2(30) NOT NULL,
    last_name VARCHAR2(30) NOT NULL,
    email VARCHAR2(80) UNIQUE,
    dept_id NUMBER(5),
    CONSTRAINT fk_student_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

ALTER TABLE student ADD CONSTRAINT pk_student PRIMARY KEY (student_id);

CREATE TABLE course (
    course_id NUMBER(5),
    course_name VARCHAR2(60) NOT NULL,
    credits NUMBER(2) CHECK (credits > 0),
    dept_id NUMBER(5),
    CONSTRAINT pk_course PRIMARY KEY (course_id),
    CONSTRAINT fk_course_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE enrollment (
    enrollment_id NUMBER(8),
    student_id NUMBER(6),
    course_id NUMBER(5),
    enroll_date DATE DEFAULT SYSDATE,
    grade VARCHAR2(2),
    CONSTRAINT pk_enrollment PRIMARY KEY (enrollment_id),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES student(student_id),
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES course(course_id)
);

ALTER TABLE student ADD (phone VARCHAR2(15), admission_year NUMBER(4));

ALTER TABLE student MODIFY (email VARCHAR2(100) NOT NULL);

ALTER TABLE department RENAME COLUMN hod_name TO head_of_dept;

ALTER TABLE student DROP COLUMN admission_year;

DESC department;
DESC student;
DESC course;
DESC enrollment;
