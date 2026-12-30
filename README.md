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


