SELECT VERSION();
CREATE DATABASE financial_analytics;
USE financial_analytics;
SELECT DATABASE();
SELECT COUNT(*) 
FROM transactions;
SHOW TABLES;
SELECT COUNT(*) AS total_rows
FROM transactions;
select * from transactions limit 10;
select * from chart_of_accounts;
select * from customers;

SELECT COUNT(*) AS total_rows
FROM bills;

USE financial_analytics;

drop table invoices;

DESCRIBE vendors;

ALTER TABLE vendors
RENAME COLUMN `ï»¿vendor_id` TO vendor_id;

ALTER TABLE chart_of_accounts
RENAME COLUMN `ï»¿account_id` TO account_id;

ALTER TABLE customers
RENAME COLUMN `ï»¿customer_id` TO customer_id;

ALTER TABLE transactions
RENAME COLUMN `ï»¿transaction_line_id` TO transaction_line_id;

SELECT
    TABLE_NAME,
    COLUMN_NAME AS first_column
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'financial_analytics'
AND ORDINAL_POSITION = 1
ORDER BY TABLE_NAME;

SELECT 'chart_of_accounts' AS table_name, COUNT(*) AS total_rows
FROM chart_of_accounts

UNION ALL

SELECT 'customers', COUNT(*)
FROM customers

UNION ALL

SELECT 'transactions', COUNT(*)
FROM transactions

UNION ALL

SELECT 'vendors', COUNT(*)
FROM vendors
UNION ALL

SELECT 'bills', COUNT(*)
FROM bills

UNION ALL

SELECT 'invoices', COUNT(*)
FROM invoices;



CREATE TABLE bills (
    bill_id VARCHAR(20) PRIMARY KEY,
    vendor_id VARCHAR(20) NOT NULL,
    bill_date DATE NOT NULL,
    due_date DATE NOT NULL,
    expense_account_id INT NOT NULL,
    subtotal DECIMAL(12,2),
    tax_rate DECIMAL(5,4),
    tax_amount DECIMAL(12,2),
    total_amount DECIMAL(12,2),
    amount_paid DECIMAL(12,2),
    outstanding_amount DECIMAL(12,2),
    bill_status VARCHAR(20)
);

CREATE TABLE invoices (
    invoice_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    subtotal DECIMAL(12,2),
    tax_rate DECIMAL(5,4),
    tax_amount DECIMAL(12,2),
    total_amount DECIMAL(12,2),
    amount_paid DECIMAL(12,2),
    outstanding_amount DECIMAL(12,2),
    invoice_status VARCHAR(20)
);

show tables;