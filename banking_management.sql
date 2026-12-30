-- Banking Management System | MySQL 8.0+
DROP DATABASE IF EXISTS banking_management;
CREATE DATABASE banking_management;
USE banking_management;

CREATE TABLE branches (
  branch_id INT AUTO_INCREMENT PRIMARY KEY,
  branch_name VARCHAR(100) NOT NULL,
  city VARCHAR(60) NOT NULL,
  ifsc_code VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  phone VARCHAR(20) UNIQUE,
  city VARCHAR(60),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id INT AUTO_INCREMENT PRIMARY KEY,
  branch_id INT NOT NULL,
  employee_name VARCHAR(120) NOT NULL,
  job_title VARCHAR(60) NOT NULL,
  hire_date DATE NOT NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE accounts (
  account_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  branch_id INT NOT NULL,
  account_number VARCHAR(24) NOT NULL UNIQUE,
  account_type ENUM('SAVINGS','CURRENT','SALARY') NOT NULL,
  balance DECIMAL(15,2) NOT NULL DEFAULT 0 CHECK (balance >= 0),
  account_status ENUM('ACTIVE','FROZEN','CLOSED') NOT NULL DEFAULT 'ACTIVE',
  opened_at DATE NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
  INDEX idx_accounts_customer(customer_id),
  INDEX idx_accounts_branch_status(branch_id, account_status)
);

CREATE TABLE loans (
  loan_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  branch_id INT NOT NULL,
  loan_type ENUM('HOME','PERSONAL','EDUCATION','VEHICLE','BUSINESS') NOT NULL,
  principal_amount DECIMAL(15,2) NOT NULL CHECK (principal_amount > 0),
  interest_rate DECIMAL(5,2) NOT NULL CHECK (interest_rate >= 0),
  loan_status ENUM('PENDING','APPROVED','REJECTED','CLOSED') NOT NULL DEFAULT 'PENDING',
  application_date DATE NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE transfers (
  transfer_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  from_account_id BIGINT NOT NULL,
  to_account_id BIGINT NOT NULL,
  amount DECIMAL(15,2) NOT NULL CHECK (amount > 0),
  transfer_status ENUM('COMPLETED','FAILED') NOT NULL,
  transfer_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CHECK (from_account_id <> to_account_id),
  FOREIGN KEY (from_account_id) REFERENCES accounts(account_id),
  FOREIGN KEY (to_account_id) REFERENCES accounts(account_id)
);

CREATE TABLE transactions (
  transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  account_id BIGINT NOT NULL,
  transfer_id BIGINT NULL,
  transaction_type ENUM('DEPOSIT','WITHDRAWAL','TRANSFER_IN','TRANSFER_OUT') NOT NULL,
  amount DECIMAL(15,2) NOT NULL CHECK (amount > 0),
  transaction_status ENUM('SUCCESS','FAILED') NOT NULL,
  description VARCHAR(255),
  transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (account_id) REFERENCES accounts(account_id),
  FOREIGN KEY (transfer_id) REFERENCES transfers(transfer_id),
  INDEX idx_tx_account_time(account_id, transaction_time),
  INDEX idx_tx_type_status(transaction_type, transaction_status)
);

INSERT INTO branches(branch_name,city,ifsc_code) VALUES
('Central Branch','Bhopal','BKMG0001001'),
('South Branch','Indore','BKMG0001002'),
('Metro Branch','Mumbai','BKMG0001003'),
('North Branch','Delhi','BKMG0001004');

INSERT INTO customers(first_name,last_name,email,phone,city) VALUES
('Aarav','Sharma','aarav@example.com','9000000101','Bhopal'),
('Priya','Verma','priya@example.com','9000000102','Indore'),
('Rahul','Patel','rahul@example.com','9000000103','Mumbai'),
('Sneha','Gupta','sneha@example.com','9000000104','Delhi'),
('Vikram','Singh','vikram@example.com','9000000105','Bhopal'),
('Ananya','Rao','ananya@example.com','9000000106','Indore'),
('Karan','Mehta','karan@example.com','9000000107','Mumbai'),
('Isha','Khan','isha@example.com','9000000108','Delhi');

INSERT INTO employees(branch_id,employee_name,job_title,hire_date) VALUES
(1,'Neha Joshi','Branch Manager','2019-05-10'),
(1,'Rohit Soni','Relationship Officer','2021-07-14'),
(2,'Meenal Shah','Branch Manager','2018-02-20'),
(3,'Arjun Nair','Operations Officer','2020-10-01'),
(4,'Pooja Malhotra','Branch Manager','2017-09-12');

INSERT INTO accounts(customer_id,branch_id,account_number,account_type,balance,account_status,opened_at) VALUES
(1,1,'100000000001','SAVINGS',45000,'ACTIVE','2021-01-10'),
(2,2,'100000000002','SAVINGS',62000,'ACTIVE','2020-06-18'),
(3,3,'100000000003','CURRENT',125000,'ACTIVE','2019-03-25'),
(4,4,'100000000004','SALARY',28000,'ACTIVE','2022-08-11'),
(5,1,'100000000005','SAVINGS',8500,'ACTIVE','2023-02-04'),
(6,2,'100000000006','SAVINGS',15000,'ACTIVE','2022-12-19'),
(7,3,'100000000007','CURRENT',97000,'ACTIVE','2021-09-07'),
(8,4,'100000000008','SAVINGS',3200,'ACTIVE','2024-04-15'),
(1,1,'100000000009','SALARY',18000,'ACTIVE','2024-01-02'),
(5,1,'100000000010','SAVINGS',0,'FROZEN','2024-07-20');

INSERT INTO loans(customer_id,branch_id,loan_type,principal_amount,interest_rate,loan_status,application_date) VALUES
(1,1,'HOME',2500000,8.25,'APPROVED','2024-02-10'),
(2,2,'PERSONAL',300000,11.50,'PENDING','2025-01-15'),
(3,3,'BUSINESS',1500000,10.25,'APPROVED','2023-11-05'),
(4,4,'EDUCATION',450000,7.75,'CLOSED','2021-07-22'),
(6,2,'VEHICLE',650000,9.10,'REJECTED','2025-04-12');

INSERT INTO transactions(account_id,transaction_type,amount,transaction_status,description,transaction_time) VALUES
(1,'DEPOSIT',10000,'SUCCESS','Cash deposit','2026-11-01 09:15:00'),
(1,'WITHDRAWAL',2500,'SUCCESS','ATM withdrawal','2026-11-03 13:20:00'),
(2,'DEPOSIT',15000,'SUCCESS','Salary credit','2026-11-05 10:00:00'),
(2,'WITHDRAWAL',3000,'SUCCESS','Utility payment','2026-11-08 16:30:00'),
(3,'DEPOSIT',50000,'SUCCESS','Business deposit','2026-11-10 11:45:00'),
(3,'WITHDRAWAL',12000,'SUCCESS','Vendor payment','2026-11-12 14:10:00'),
(4,'DEPOSIT',28000,'SUCCESS','Monthly salary','2026-11-01 08:30:00'),
(5,'WITHDRAWAL',1000,'SUCCESS','Cash withdrawal','2026-11-14 12:00:00'),
(6,'DEPOSIT',5000,'SUCCESS','Cash deposit','2026-11-16 09:00:00'),
(7,'WITHDRAWAL',7500,'SUCCESS','Supplier payment','2026-11-18 15:00:00'),
(8,'DEPOSIT',2000,'SUCCESS','Cash deposit','2026-11-20 10:30:00'),
(1,'DEPOSIT',4000,'SUCCESS','Online transfer received','2026-12-02 09:40:00'),
(2,'WITHDRAWAL',1200,'SUCCESS','Shopping payment','2026-12-04 18:20:00'),
(3,'DEPOSIT',22000,'SUCCESS','Customer payment','2026-12-07 12:10:00'),
(4,'WITHDRAWAL',5000,'SUCCESS','Rent payment','2026-12-09 11:00:00'),
(7,'DEPOSIT',18000,'SUCCESS','Business receipt','2026-12-11 14:35:00');

DELIMITER $$

CREATE PROCEDURE sp_deposit(IN p_account_id BIGINT, IN p_amount DECIMAL(15,2), IN p_note VARCHAR(255))
BEGIN
  DECLARE v_status VARCHAR(20);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  IF p_amount IS NULL OR p_amount <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Deposit amount must be positive';
  END IF;
  START TRANSACTION;
  SELECT account_status INTO v_status FROM accounts WHERE account_id=p_account_id FOR UPDATE;
  IF v_status IS NULL OR v_status <> 'ACTIVE' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Account does not exist or is not active';
  END IF;
  UPDATE accounts SET balance=balance+p_amount WHERE account_id=p_account_id;
  INSERT INTO transactions(account_id,transaction_type,amount,transaction_status,description)
  VALUES(p_account_id,'DEPOSIT',p_amount,'SUCCESS',p_note);
  COMMIT;
END$$

CREATE PROCEDURE sp_withdraw(IN p_account_id BIGINT, IN p_amount DECIMAL(15,2), IN p_note VARCHAR(255))
BEGIN
  DECLARE v_balance DECIMAL(15,2);
  DECLARE v_status VARCHAR(20);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  IF p_amount IS NULL OR p_amount <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Withdrawal amount must be positive';
  END IF;
  START TRANSACTION;
  SELECT balance,account_status INTO v_balance,v_status
  FROM accounts WHERE account_id=p_account_id FOR UPDATE;
  IF v_status IS NULL OR v_status <> 'ACTIVE' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Account does not exist or is not active';
  END IF;
  IF v_balance < p_amount THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient account balance';
  END IF;
  UPDATE accounts SET balance=balance-p_amount WHERE account_id=p_account_id;
  INSERT INTO transactions(account_id,transaction_type,amount,transaction_status,description)
  VALUES(p_account_id,'WITHDRAWAL',p_amount,'SUCCESS',p_note);
  COMMIT;
END$$

CREATE PROCEDURE sp_transfer(IN p_from BIGINT, IN p_to BIGINT, IN p_amount DECIMAL(15,2))
BEGIN
  DECLARE v_balance DECIMAL(15,2);
  DECLARE v_from_status VARCHAR(20);
  DECLARE v_to_status VARCHAR(20);
  DECLARE v_transfer_id BIGINT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;

  IF p_amount IS NULL OR p_amount <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Transfer amount must be positive';
  END IF;
  IF p_from=p_to THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source and destination accounts must differ';
  END IF;

  START TRANSACTION;
  -- Lock both account rows in ascending ID order.
  SELECT account_status INTO v_from_status FROM accounts
    WHERE account_id=LEAST(p_from,p_to) FOR UPDATE;
  SELECT account_status INTO v_to_status FROM accounts
    WHERE account_id=GREATEST(p_from,p_to) FOR UPDATE;

  SELECT balance,account_status INTO v_balance,v_from_status
    FROM accounts WHERE account_id=p_from;
  SELECT account_status INTO v_to_status FROM accounts WHERE account_id=p_to;

  IF v_from_status IS NULL OR v_to_status IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='One or both accounts do not exist';
  END IF;
  IF v_from_status <> 'ACTIVE' OR v_to_status <> 'ACTIVE' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Both accounts must be active';
  END IF;
  IF v_balance < p_amount THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient balance';
  END IF;

  UPDATE accounts SET balance=balance-p_amount WHERE account_id=p_from;
  UPDATE accounts SET balance=balance+p_amount WHERE account_id=p_to;

  INSERT INTO transfers(from_account_id,to_account_id,amount,transfer_status)
  VALUES(p_from,p_to,p_amount,'COMPLETED');
  SET v_transfer_id=LAST_INSERT_ID();

  INSERT INTO transactions(account_id,transfer_id,transaction_type,amount,transaction_status,description)
  VALUES
    (p_from,v_transfer_id,'TRANSFER_OUT',p_amount,'SUCCESS','Outgoing account transfer'),
    (p_to,v_transfer_id,'TRANSFER_IN',p_amount,'SUCCESS','Incoming account transfer');
  COMMIT;
END$$

DELIMITER ;

CREATE VIEW vw_customer_account_summary AS
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       c.city AS customer_city, a.account_id, a.account_number,
       a.account_type, a.balance, a.account_status, b.branch_name
FROM customers c
JOIN accounts a ON a.customer_id=c.customer_id
JOIN branches b ON b.branch_id=a.branch_id;

CREATE VIEW vw_monthly_transaction_summary AS
SELECT DATE_FORMAT(transaction_time,'%Y-%m') AS transaction_month,
       transaction_type, COUNT(*) AS transaction_count, SUM(amount) AS total_amount
FROM transactions
WHERE transaction_status='SUCCESS'
GROUP BY DATE_FORMAT(transaction_time,'%Y-%m'),transaction_type;

-- Q1: Account and customer details
SELECT * FROM vw_customer_account_summary ORDER BY customer_id,account_id;

-- Q2: Total active account balance by branch
SELECT b.branch_name,SUM(a.balance) AS total_balance
FROM branches b JOIN accounts a ON a.branch_id=b.branch_id
WHERE a.account_status='ACTIVE'
GROUP BY b.branch_id,b.branch_name ORDER BY total_balance DESC;

-- Q3: Top five customers by successful transaction value
SELECT c.customer_id,CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       SUM(t.amount) AS transaction_value
FROM customers c
JOIN accounts a ON a.customer_id=c.customer_id
JOIN transactions t ON t.account_id=a.account_id
WHERE t.transaction_status='SUCCESS'
GROUP BY c.customer_id,c.first_name,c.last_name
ORDER BY transaction_value DESC LIMIT 5;

-- Q4: Monthly transaction summary
SELECT * FROM vw_monthly_transaction_summary
ORDER BY transaction_month,transaction_type;

-- Q5: Customers with no successful transactions
SELECT c.customer_id,c.first_name,c.last_name
FROM customers c
WHERE NOT EXISTS (
  SELECT 1 FROM accounts a JOIN transactions t ON t.account_id=a.account_id
  WHERE a.customer_id=c.customer_id AND t.transaction_status='SUCCESS'
);

-- Q6: Rank accounts by balance within each branch
WITH ranked_accounts AS (
  SELECT b.branch_name,a.account_number,a.balance,
         DENSE_RANK() OVER(PARTITION BY b.branch_id ORDER BY a.balance DESC) AS balance_rank
  FROM accounts a JOIN branches b ON b.branch_id=a.branch_id
  WHERE a.account_status='ACTIVE'
)
SELECT * FROM ranked_accounts WHERE balance_rank<=3
ORDER BY branch_name,balance_rank;

-- Q7: Low-balance active accounts (illustrative threshold: Rs. 5,000)
SELECT account_id,account_number,balance FROM accounts
WHERE account_status='ACTIVE' AND balance<5000 ORDER BY balance;

-- Q8: Loan portfolio by type and status
SELECT loan_type,loan_status,COUNT(*) AS loan_count,
       SUM(principal_amount) AS total_principal
FROM loans GROUP BY loan_type,loan_status ORDER BY loan_type,loan_status;

-- Q9: Branch transaction volume
SELECT b.branch_name,COUNT(t.transaction_id) AS transaction_count,
       COALESCE(SUM(t.amount),0) AS transaction_value
FROM branches b
LEFT JOIN accounts a ON a.branch_id=b.branch_id
LEFT JOIN transactions t ON t.account_id=a.account_id AND t.transaction_status='SUCCESS'
GROUP BY b.branch_id,b.branch_name ORDER BY transaction_value DESC;

-- Q10: Rule-based large-transaction review (not a fraud determination)
SELECT transaction_id,account_id,amount,transaction_time
FROM transactions WHERE transaction_status='SUCCESS' AND amount>=50000
ORDER BY transaction_time DESC;

CREATE INDEX idx_transactions_time_status ON transactions(transaction_time,transaction_status);
CREATE INDEX idx_transfers_from_time ON transfers(from_account_id,transfer_time);

EXPLAIN
SELECT account_id,SUM(amount) AS total_deposits
FROM transactions
WHERE transaction_type='DEPOSIT' AND transaction_status='SUCCESS'
  AND transaction_time>='2026-11-01'
GROUP BY account_id;

-- Test manually, one at a time:
-- CALL sp_deposit(1,2000.00,'Portfolio test deposit');
-- CALL sp_withdraw(1,500.00,'Portfolio test withdrawal');
-- CALL sp_transfer(1,2,1000.00);
-- SELECT * FROM accounts;
-- SELECT * FROM transactions ORDER BY transaction_id DESC;
-- SELECT * FROM transfers ORDER BY transfer_id DESC;
