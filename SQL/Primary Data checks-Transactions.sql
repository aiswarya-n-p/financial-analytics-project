USE financial_analytics;
SHOW TABLES;
DESCRIBE transactions;
SELECT transaction_date
FROM transactions
WHERE transaction_date IS NOT NULL
AND STR_TO_DATE(transaction_date, '%Y-%m-%d') IS NULL;
SET SQL_SAFE_UPDATES = 0;
UPDATE transactions
SET transaction_date = DATE_FORMAT(
    STR_TO_DATE(transaction_date, '%d-%m-%Y'),
    '%Y-%m-%d'
)
WHERE transaction_date IS NOT NULL;
SELECT transaction_date
FROM transactions
LIMIT 5;
SET SQL_SAFE_UPDATES = 1;
SELECT
    MAX(CHAR_LENGTH(transaction_line_id)) AS line_id_length,
    MAX(CHAR_LENGTH(journal_entry_id)) AS journal_id_length,
    MAX(CHAR_LENGTH(transaction_type)) AS transaction_type_length,
    MAX(CHAR_LENGTH(document_type)) AS document_type_length,
    MAX(CHAR_LENGTH(document_id)) AS document_id_length,
    MAX(CHAR_LENGTH(customer_id)) AS customer_id_length,
    MAX(CHAR_LENGTH(vendor_id)) AS vendor_id_length,
    MAX(CHAR_LENGTH(description)) AS description_length
FROM transactions;

SELECT
    MAX(debit) AS maximum_debit,
    MAX(credit) AS maximum_credit,
    SUM(debit) AS total_debit,
    SUM(credit) AS total_credit
FROM transactions;

ALTER TABLE transactions
MODIFY transaction_line_id VARCHAR(20),
MODIFY journal_entry_id VARCHAR(20),
MODIFY transaction_date DATE,
MODIFY transaction_type VARCHAR(30),
MODIFY document_type VARCHAR(30),
MODIFY document_id VARCHAR(30),
MODIFY customer_id VARCHAR(20),
MODIFY vendor_id VARCHAR(20),
MODIFY description VARCHAR(255),
MODIFY debit DECIMAL(12,2),
MODIFY credit DECIMAL(12,2);

DESCRIBE transactions;
-- --duplicate count 
SELECT
    transaction_line_id,
    COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_line_id
HAVING COUNT(*) > 1;

-- missing value count 
SELECT COUNT(*) AS missing_transaction_ids
FROM transactions
WHERE transaction_line_id IS NULL;

ALTER TABLE transactions
MODIFY transaction_line_id VARCHAR(20) NOT NULL,
ADD PRIMARY KEY (transaction_line_id);