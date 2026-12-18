CREATE TABLE product_rel (
    prod_id NUMBER(5) PRIMARY KEY,
    prod_name VARCHAR2(50),
    price NUMBER(10, 2),
    quantity NUMBER(5)
);

INSERT INTO product_rel VALUES (101, 'Keyboard', 1200, 25);
INSERT INTO product_rel VALUES (102, 'Mouse', 650, 40);
INSERT INTO product_rel VALUES (103, 'Monitor', 14500, 10);
INSERT INTO product_rel VALUES (104, 'USB Hub', 800, 15);
INSERT INTO product_rel VALUES (105, 'Webcam', 3200, 10);
COMMIT;

SELECT * FROM product_rel WHERE price = 1200;

SELECT * FROM product_rel WHERE quantity != 10;

SELECT * FROM product_rel WHERE quantity <> 25;

SELECT * FROM product_rel WHERE price > 1000;

SELECT * FROM product_rel WHERE price < 1000;

SELECT * FROM product_rel WHERE price >= 3200;

SELECT * FROM product_rel WHERE quantity <= 15;
