-- Transactions
-- ACID-
 -- Atomicity-all operation within a transaction completed
-- Consistency-database is move from the one valid 
-- Isolation- 
-- Durability-
use hefshinedb;

CREATE TABLE Account(
AccountID int PRIMARY KEY AUTO_INCREMENT,
AccountHolderName VARCHAR(100) NOT NULL,
Balance DECIMAL(10,2) NOT NULL DEFAULT 0.00
);
drop table Account;

drop table Transaction;
CREATE TABLE Transaction(
TransactionID int PRIMARY KEY AUTO_INCREMENT,
FromAccount int,
ToAccount int,
Amount Decimal(10,2) NOT NULL,
TransactionType ENUM('DEPOSIT','WITHDRAW','TRANSFER') NOT NULL,
TransactionDate DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(FromAccount)REFERENCES Account(AccountID),
FOREIGN KEY(ToAccount)REFERENCES Account(AccountID));

insert into Account(AccountHolderName, Balance)
values
('John',8000.00),
('Priya',12000),
('Amit',5000);

select * from Account;
select * from Transaction;

-- 1.-- 1. Write a query to deposit RS 2000 into John’s account using a transaction.
start Transaction;
UPDATE Account SET Balance = Balance + 2000 WHERE AccountHolderName="John";

insert into Transaction (FromAccount, ToAccount, Amount, TransactionType)
values(NULL,(select AccountID from Account Where AccountHolderName="John"),2000,'DEPOSIT');

commit;


--  2. Write a query to withdraw RS 3000 from Priya’s account and record it in the Transactions table.
start transaction;
UPDATE Account SET Balance = Balance + 3000 WHERE AccountHolderName="Priya";

insert into Transaction (FromAccount, ToAccount, Amount, TransactionType)
values(NULL,(select AccountID from Account Where AccountHolderName="Priya"),3000,'WITHDRAW');

commit;
select * from Account;
select * from Transaction;


-- 3 . Write a query to transfer RS 1500 from John’s account to Amit’s account using START TRANSACTION and COMMIT
start transaction;
UPDATE Account SET Balance = Balance + 1500 WHERE AccountHolderName="Amit";
UPDATE Account SET Balance = Balance  - 1500 WHERE AccountHolderName="John";

insert into Transaction(FromAccount, ToAccount, Amount, TransactionType)
values((select AccountID from Account Where AccountHolderName="John"),
(select AccountID from Account Where AccountHolderName="Amit"),1500,'Transfer');

commit;

-- 4. Write a query using SAVEPOINT and ROLLBACK TO to partially undo changes in a transaction.

START TRANSACTION;
UPDATE Account SET Balance = Balance - 1500 WHERE AccountHolderName = 'John';
SAVEPOINT sp1;

UPDATE Account SET Balance = Balance + 1500 WHERE AccountHolderName = 'Amit';
SAVEPOINT sp2;

ROLLBACK TO SAVEPOINT sp1;

COMMIT;
 
 
-- 5. Write a query to test a ROLLBACK statement after multiple updates.
START TRANSACTION;

UPDATE Account SET Balance = Balance + 1000 WHERE AccountHolderName = 'John';
UPDATE Account SET Balance = Balance - 500 WHERE AccountHolderName = 'Priya';
UPDATE Account SET Balance = Balance + 2000 WHERE AccountHolderName = 'Amit';

SELECT * FROM Account;
ROLLBACK;
SELECT * FROM Account;
 
-- 6. Write a query to display all transactions ordered by the latest date. 

SELECT *
FROM Transaction
ORDER BY TransactionDate DESC;

-- 7.Write a query to show account holders whose balance is below RS 5000.

SELECT AccountHolderName, Balance
FROM Account
WHERE Balance < 5000;
