USE financial_analytics;
DESCRIBE chart_of_accounts;
SELECT
    MAX(CHAR_LENGTH(account_name)) AS max_account_name_length,
    MAX(CHAR_LENGTH(account_type)) AS max_account_type_length,
    MAX(CHAR_LENGTH(account_category)) AS max_account_category_length
FROM chart_of_accounts;

ALTER TABLE chart_of_accounts
MODIFY account_name VARCHAR(50),
MODIFY account_type VARCHAR(20),
MODIFY account_category VARCHAR(30);

-- Check duplicate account IDs
select account_id,count(*) as count_of_account_id
from chart_of_accounts
group by account_id
having count(*)>1;

-- Check missing account IDs
SELECT count(*)
FROM chart_of_accounts
where account_id is null;

-- setting constraints
ALTER TABLE chart_of_accounts
MODIFY account_id INT NOT NULL,
ADD PRIMARY KEY (account_id);
------------------------------------------------------------------------------------------------------- 
describe customers;

SELECT
    MAX(CHAR_LENGTH(customer_id)) AS max_customer_id_length,
    MAX(CHAR_LENGTH(customer_name)) AS max_customer_name_length,
    MAX(CHAR_LENGTH(city)) AS max_city_length,
    MAX(CHAR_LENGTH(customer_type)) AS max_customer_type_length,
    MAX(CHAR_LENGTH(customer_status)) AS max_customer_status_length
FROM customers;

ALTER TABLE customers
MODIFY customer_id VARCHAR(20),
MODIFY customer_name VARCHAR(50),
MODIFY city VARCHAR(30),
MODIFY customer_type VARCHAR(20),
MODIFY credit_limit DECIMAL(12,2),
MODIFY customer_status VARCHAR(20);

-- checking duplicates 
select customer_id ,count(*) as duplicate_count
from customers
group by customer_id
having count(*) >1;

-- checking missing values 
select count(*) as missing_customer_ids
from customers
where customer_id is null;

ALTER TABLE customers
MODIFY customer_id VARCHAR(20) NOT NULL,
ADD PRIMARY KEY (customer_id);

------------------------------------------------------------------------------------------------------- 

DESCRIBE vendors;

SELECT
    MAX(CHAR_LENGTH(vendor_id)) AS max_vendor_id_length,
    MAX(CHAR_LENGTH(vendor_name)) AS max_vendor_name_length,
    MAX(CHAR_LENGTH(city)) AS max_city_length,
    MAX(CHAR_LENGTH(vendor_category)) AS max_vendor_category_length,
    MAX(CHAR_LENGTH(vendor_status)) AS max_vendor_status_length
FROM vendors;

ALTER TABLE vendors
MODIFY vendor_id VARCHAR(20),
MODIFY vendor_name VARCHAR(50),
MODIFY city VARCHAR(30),
MODIFY vendor_category VARCHAR(30),
MODIFY payment_terms_days INT,
MODIFY vendor_status VARCHAR(20);

-- check duplicates-- 
SELECT vendor_id ,count(*) as dupliacte_count
FROM vendors
GROUP BY vendor_id
having count(*)>1;

-- checking missing values 
SELECT COUNT(*) as missing_vendor_id
FROM vendors
where vendor_id is null;

ALTER TABLE vendors
MODIFY vendor_id VARCHAR(20) NOT NULL,
ADD PRIMARY KEY (vendor_id);

------------------------------------------------------------------------------------------------------- 
DESCRIBE invoices;
-- check duplicates-- 
SELECT invoice_id ,count(*) as duplicate_count
FROM invoices
GROUP BY invoice_id
having count(*)>1;

-- checking missing values 
SELECT COUNT(*) as missing_invoice_id
FROM invoices
where invoice_id is null;

------------------------------------------------------------------------------------------------------- 
DESCRIBE bills;
-- check duplicates-- 
SELECT bill_id ,count(*) as duplicate_count
FROM bills
GROUP BY bill_id
having count(*)>1;

-- checking missing values 
SELECT COUNT(*) as missing_bill_id
FROM bills
where bill_id is null;
------------------------------------------------------------------------------------------------------- 


