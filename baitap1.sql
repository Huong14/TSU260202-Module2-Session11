CREATE DATABASE session11;
USE session11;

CREATE TABLE accounts(
   acc_id INT PRIMARY KEY AUTO_INCREMENT,
   cus_name VARCHAR(100) NOT NULL,
   balance DECIMAL(15,2)
);

INSERT INTO accounts(cus_name,balance) VALUES
    ('Tran A',0),
    ('Tran B',20000000),
    ('Tran C',230000),
    ('Tran D',5500000),
    ('Tran E',300000),
    ('Tran F',700000),
    ('Tran G',80000000),
    ('Tran H',90000000),
    ('Tran I',2000000),
    ('Tran L',0);
    
SELECT * FROM accounts WHERE acc_id = 1;

START TRANSACTION;
  UPDATE accounts SET balance = balance + 1000000
  WHERE acc_id = 1;
COMMIT;