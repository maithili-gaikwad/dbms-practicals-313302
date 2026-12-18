CREATE TABLE sales_data (
    sale_id NUMBER(5) PRIMARY KEY,
    category VARCHAR2(30),
    amount NUMBER(10, 2)
);

INSERT INTO sales_data VALUES (1, 'Electronics', 15000);
INSERT INTO sales_data VALUES (2, 'Clothing', 3500);
INSERT INTO sales_data VALUES (3, 'Electronics', 22000);
INSERT INTO sales_data VALUES (4, 'Books', 1200);
INSERT INTO sales_data VALUES (5, 'Clothing', 4800);
INSERT INTO sales_data VALUES (6, 'Books', NULL);
COMMIT;

SELECT COUNT(*) AS total_rows FROM sales_data;

SELECT COUNT(amount) AS non_null_amounts FROM sales_data;

SELECT COUNT(DISTINCT category) AS unique_categories FROM sales_data;

SELECT SUM(amount) AS total_sales FROM sales_data;

SELECT AVG(amount) AS average_sale FROM sales_data;

SELECT MIN(amount) AS minimum_sale FROM sales_data;

SELECT MAX(amount) AS maximum_sale FROM sales_data;
