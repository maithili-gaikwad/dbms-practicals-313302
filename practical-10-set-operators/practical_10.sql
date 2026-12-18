CREATE TABLE club_coding (
    member_id NUMBER(5),
    member_name VARCHAR2(50)
);

CREATE TABLE club_robotics (
    member_id NUMBER(5),
    member_name VARCHAR2(50)
);

INSERT INTO club_coding VALUES (1, 'Aarav');
INSERT INTO club_coding VALUES (2, 'Isha');
INSERT INTO club_coding VALUES (3, 'Rohan');
INSERT INTO club_coding VALUES (4, 'Tanvi');

INSERT INTO club_robotics VALUES (3, 'Rohan');
INSERT INTO club_robotics VALUES (4, 'Tanvi');
INSERT INTO club_robotics VALUES (5, 'Kunal');
INSERT INTO club_robotics VALUES (6, 'Meera');
COMMIT;

SELECT member_id, member_name FROM club_coding
UNION
SELECT member_id, member_name FROM club_robotics;

SELECT member_id, member_name FROM club_coding
UNION ALL
SELECT member_id, member_name FROM club_robotics;

SELECT member_id, member_name FROM club_coding
INTERSECT
SELECT member_id, member_name FROM club_robotics;

SELECT member_id, member_name FROM club_coding
MINUS
SELECT member_id, member_name FROM club_robotics;

SELECT member_id, member_name FROM club_robotics
MINUS
SELECT member_id, member_name FROM club_coding;
