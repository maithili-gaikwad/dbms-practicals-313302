CREATE TABLE bank_account (
    acc_no NUMBER(6) PRIMARY KEY,
    holder_name VARCHAR2(50) NOT NULL,
    balance NUMBER(12, 2)
);

INSERT INTO bank_account VALUES (1001, 'Meera Nair', 25000);
INSERT INTO bank_account VALUES (1002, 'Siddharth Rao', 40000);
COMMIT;

SELECT * FROM bank_account;

UPDATE bank_account SET balance = balance - 5000 WHERE acc_no = 1001;
SAVEPOINT sp_debit;

UPDATE bank_account SET balance = balance + 5000 WHERE acc_no = 1002;
SAVEPOINT sp_credit;

DELETE FROM bank_account WHERE acc_no = 1002;
SELECT * FROM bank_account;

ROLLBACK TO SAVEPOINT sp_credit;
SELECT * FROM bank_account;

ROLLBACK TO SAVEPOINT sp_debit;
SELECT * FROM bank_account;

ROLLBACK;
SELECT * FROM bank_account;

UPDATE bank_account SET balance = balance + 2000 WHERE acc_no = 1001;
COMMIT;

SELECT * FROM bank_account;
