# Banking Management System using MySQL

## Overview
A relational banking database that models customers, branches, employees, accounts, loans, transfers and transactions. The project demonstrates database design, transaction processing and SQL-based reporting using MySQL 8.0+.

## Business objectives
- Maintain centralized customer and account records.
- Record deposits, withdrawals and fund transfers.
- Keep account balances consistent.
- Maintain transaction history for audit and reporting.
- Analyze branch activity, customer transactions and loan portfolios.

## Technologies
MySQL 8.0+, MySQL Workbench, SQL, stored procedures, transactions, views, constraints, indexes and window functions.

## Tables
`branches`, `customers`, `employees`, `accounts`, `loans`, `transfers`, `transactions`.

## Key features
1. Relational schema with primary keys, foreign keys, unique and CHECK constraints.
2. Stored procedures for deposits, withdrawals and account-to-account transfers.
3. Transaction rollback and error propagation in procedures.
4. Row-level locking while changing account balances.
5. Transaction history for deposits, withdrawals and both sides of transfers.
6. Views for customer-account and monthly transaction summaries.
7. Analytical queries for branch balances, customer transaction value, account rankings, low balances and loan portfolios.
8. Indexes and EXPLAIN for query-plan inspection.

## How to run
1. Install MySQL 8.0+ and open MySQL Workbench.
2. Open `banking_management.sql` and execute the full script.
3. Refresh Schemas and select `banking_management`.
4. Run the reporting queries included at the end of the script.
5. Test procedures individually:
   - `CALL sp_deposit(1,2000.00,'Portfolio test deposit');`
   - `CALL sp_withdraw(1,500.00,'Portfolio test withdrawal');`
   - `CALL sp_transfer(1,2,1000.00);`
6. Verify balances and history using `SELECT * FROM accounts;`, `SELECT * FROM transactions;` and `SELECT * FROM transfers;`.

## Validation ideas
- Attempt a withdrawal above the available balance; it should fail without changing the balance.
- Attempt a transfer involving a frozen account; it should fail.
- Verify a successful transfer creates one transfer record and two transaction records.
- Compare source and destination balances before and after a transfer.
- Run EXPLAIN on the analytical query and inspect its execution plan.

## Limitations
This is an educational portfolio project using synthetic data, not a production banking system. It does not implement authentication, authorization, encryption, regulatory compliance, payment-network integration, full fraud detection, interest accrual or reversal workflows. Production systems require additional security, reconciliation, audit and concurrency controls.

## Resume description
**Banking Transaction Management System | MySQL**
Designed a relational database to manage customer accounts, deposits, withdrawals, fund transfers and loan records. Implemented joins, CTEs, window functions and stored procedures to process transactions and analyze banking operations. Used transaction management, constraints and indexes to maintain data integrity and improve query performance.

Only claim features that you have personally executed and validated.
