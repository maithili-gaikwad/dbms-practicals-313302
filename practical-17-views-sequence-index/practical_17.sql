CREATE TABLE customer_obj (
    cust_id NUMBER(6) PRIMARY KEY,
    cust_name VARCHAR2(50) NOT NULL,
    city VARCHAR2(30),
    balance NUMBER(10, 2)
);

CREATE SEQUENCE seq_cust_id
START WITH 1001
INCREMENT BY 1
MINVALUE 1001
MAXVALUE 9999
NOCYCLE;

INSERT INTO customer_obj VALUES (seq_cust_id.NEXTVAL, 'Aditya Kulkarni', 'Pune', 15000);
INSERT INTO customer_obj VALUES (seq_cust_id.NEXTVAL, 'Snehal Joshi', 'Mumbai', 28000);
INSERT INTO customer_obj VALUES (seq_cust_id.NEXTVAL, 'Manish Deshpande', 'Pune', 19500);
COMMIT;

SELECT seq_cust_id.CURRVAL FROM dual;

ALTER SEQUENCE seq_cust_id INCREMENT BY 5;

CREATE VIEW vw_pune_customers AS
SELECT cust_id, cust_name, balance
FROM customer_obj
WHERE city = 'Pune';

SELECT * FROM vw_pune_customers;

UPDATE vw_pune_customers SET balance = balance + 1000 WHERE cust_id = 1001;

CREATE OR REPLACE VIEW vw_pune_customers AS
SELECT cust_id, cust_name, city, balance
FROM customer_obj
WHERE city = 'Pune';

SELECT * FROM vw_pune_customers;

CREATE INDEX idx_cust_city ON customer_obj(city);

CREATE UNIQUE INDEX idx_cust_name_city ON customer_obj(cust_name, city);

DROP INDEX idx_cust_city;
DROP INDEX idx_cust_name_city;
DROP VIEW vw_pune_customers;
DROP SEQUENCE seq_cust_id;
