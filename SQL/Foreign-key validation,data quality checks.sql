USE financial_analytics;
-- --Foreign Key validation 
------------------------------------------------------------------------------------------------------------ 
-- --Customers → Invoices 
select * from invoices ;
select * from customers ;

select i.customer_id from 
invoices i
left join	
customers c
on i.customer_id=c.customer_id
where c.customer_id is null;
------------------------------------------------------------------------------------------------------------ 
-- --Vendors → Bills
select * from vendors limit 10;
select * from bills limit 10;

select v.vendor_id
from bills b
LEFT JOIN
vendors v
on b.vendor_id=v.vendor_id
where v.vendor_id is null;
------------------------------------------------------------------------------------------------------------ 
-- --Transactions → Chart of Accounts 
select * from transactions limit 10;
select * from chart_of_accounts limit 10;

SELECT
    t.account_id
FROM transactions t
LEFT JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_id IS NULL;
------------------------------------------------------------------------------------------------------------ 
-- --Transactions → Customers 
SELECT
    t.transaction_line_id,
    t.customer_id
FROM transactions t
LEFT JOIN customers c
    ON t.customer_id = c.customer_id
WHERE t.customer_id IS NOT NULL
AND c.customer_id IS NULL;

SELECT
    t.transaction_line_id,
    t.journal_entry_id,
    t.transaction_date,
    t.document_type,
    t.document_id,
    t.customer_id
FROM transactions t
LEFT JOIN customers c
    ON t.customer_id = c.customer_id
WHERE t.customer_id IS NOT NULL
AND c.customer_id IS NULL;

SELECT
    transaction_line_id,
    document_type,
    document_id,
    CONCAT('[', customer_id, ']') AS customer_id_check,
    customer_id IS NULL AS is_null,
    LENGTH(customer_id) AS value_length,
    vendor_id
FROM transactions
WHERE transaction_line_id IN (
    'TL001572', 'TL001573', 'TL001574',
    'TL001575', 'TL001576', 'TL001577',
    'TL001578'
);

SELECT COUNT(*) AS empty_customer_ids
FROM transactions
WHERE TRIM(customer_id) = '';

SET SQL_SAFE_UPDATES = 0;

UPDATE transactions
SET customer_id = NULL
WHERE TRIM(customer_id) = '';

SET SQL_SAFE_UPDATES = 1;

SELECT COUNT(*) AS remaining_empty_customer_ids
FROM transactions
WHERE TRIM(customer_id) = '';

SELECT
    t.transaction_line_id,
    t.customer_id
FROM transactions t
LEFT JOIN customers c
    ON t.customer_id = c.customer_id
WHERE t.customer_id IS NOT NULL
AND c.customer_id IS NULL;

-- Transactions → Vendors
SELECT
    COUNT(*) AS empty_vendor_ids
FROM transactions
WHERE TRIM(vendor_id) = '';

SELECT
    COUNT(*) AS null_vendor_ids
FROM transactions
WHERE vendor_id IS NULL;

SET SQL_SAFE_UPDATES = 0;

UPDATE transactions
SET vendor_id = NULL
WHERE TRIM(vendor_id) = '';

SET SQL_SAFE_UPDATES = 1;

SELECT
    t.transaction_line_id,
    t.vendor_id
FROM transactions t
LEFT JOIN vendors v
    ON t.vendor_id = v.vendor_id
WHERE t.vendor_id IS NOT NULL
AND v.vendor_id IS NULL;

---------------------------------------------------------------
-- Bills → Chart of Accounts 

SELECT
    b.bill_id,
    b.expense_account_id
FROM bills b
LEFT JOIN chart_of_accounts c
    ON b.expense_account_id = c.account_id
WHERE c.account_id IS NULL;
---------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------  
-- --Validate Journal Entries 
SELECT
    journal_entry_id,
    SUM(debit) AS total_debit,
    SUM(credit) AS total_credit,
    SUM(debit) - SUM(credit) AS difference
FROM transactions
GROUP BY journal_entry_id
HAVING ROUND(SUM(debit), 2) <> ROUND(SUM(credit), 2);

---------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------  
-- --Validate Invoice Amounts
SELECT
    invoice_id,
    subtotal,
    tax_amount,
    total_amount,
    (subtotal + tax_amount) AS calculated_total
FROM invoices
WHERE ROUND(subtotal + tax_amount, 2)
      <> ROUND(total_amount, 2); 
 
--  Validate invoice payment balances
SELECT
    invoice_id,
    total_amount,
    amount_paid,
    outstanding_amount,
    (amount_paid + outstanding_amount) AS calculated_total
FROM invoices
WHERE ROUND(amount_paid + outstanding_amount, 2)
      <> ROUND(total_amount, 2);
     
-- Validate Invoice Status
SELECT
    invoice_id,
    total_amount,
    amount_paid,
    outstanding_amount,
    invoice_status
FROM invoices
WHERE
    (outstanding_amount = 0 AND invoice_status <> 'Paid')
    OR
    (outstanding_amount > 0 AND invoice_status = 'Paid');
    
SELECT *
FROM invoices
WHERE invoice_id IS NULL
   OR total_amount IS NULL
   OR amount_paid IS NULL
   OR outstanding_amount IS NULL
   OR invoice_status IS NULL;
   
SELECT
    invoice_status,
    COUNT(*) AS invoice_count
FROM invoices
GROUP BY invoice_status;

SELECT
    invoice_id,
    total_amount,
    amount_paid,
    outstanding_amount,
    invoice_status
FROM invoices
WHERE
    (invoice_status = 'Paid' AND outstanding_amount <> 0)
    OR
    (invoice_status = 'Unpaid' AND amount_paid <> 0)
    OR
    (invoice_status = 'Partial'
        AND (amount_paid = 0 OR outstanding_amount = 0));
        
SELECT
    invoice_id,
    amount_paid,
    outstanding_amount,
    invoice_status
FROM invoices
LIMIT 10;

SELECT COUNT(*) AS total_invoices
FROM invoices;

SELECT
    invoice_id,
    total_amount,
    amount_paid,
    outstanding_amount,
    invoice_status
FROM invoices
WHERE
    (invoice_status = 'Paid' AND outstanding_amount <> 0)
    OR
    (invoice_status = 'Unpaid' AND amount_paid <> 0)
    OR
    (invoice_status = 'Partial'
        AND (amount_paid = 0 OR outstanding_amount = 0));

SELECT COUNT(*) AS status_errors
FROM invoices
WHERE
    (invoice_status = 'Paid' AND outstanding_amount <> 0)
    OR
    (invoice_status = 'Unpaid' AND amount_paid <> 0)
    OR
    (invoice_status = 'Partial'
        AND (amount_paid = 0 OR outstanding_amount = 0));
---------------------------------------------------------------------------------------------
-- Bills Validation--
----------------------------------------------------------------------------
 
-- --validate Bills 
SELECT
    bill_id,
    subtotal,
    tax_amount,
    total_amount,
    (subtotal + tax_amount) AS calculated_total
FROM bills
WHERE ROUND(subtotal + tax_amount, 2)
      <> ROUND(total_amount, 2);

-- Validate bill payment balances
SELECT
    bill_id,
    total_amount,
    amount_paid,
    outstanding_amount,
    (amount_paid + outstanding_amount) AS calculated_total
FROM bills
WHERE ROUND(amount_paid + outstanding_amount, 2)
      <> ROUND(total_amount, 2);
     
-- Validate bill payment status---
SELECT
    bill_id,
    total_amount,
    amount_paid,
    outstanding_amount,
    bill_status
FROM bills
WHERE
    (bill_status = 'Paid' AND outstanding_amount <> 0)
    OR
    (bill_status = 'Unpaid' AND amount_paid <> 0)
    OR
    (bill_status = 'Partial'
        AND (amount_paid = 0 OR outstanding_amount = 0));
        
        
SELECT COUNT(*) AS status_errors
FROM bills
WHERE
    (bill_status = 'Paid' AND outstanding_amount <> 0)
    OR
    (bill_status = 'Unpaid' AND amount_paid <> 0)
    OR
    (bill_status = 'Partial'
        AND (amount_paid = 0 OR outstanding_amount = 0));
-- --Validate dates 
SELECT COUNT(*) AS invalid_dates
FROM bills
WHERE due_date < bill_date;

SELECT COUNT(*) AS invalid_dates
FROM invoices
WHERE due_date < invoice_date;

-- Check negative financial values

SELECT COUNT(*) AS negative_amounts
FROM invoices
WHERE subtotal < 0
   OR tax_amount < 0
   OR total_amount < 0
   OR amount_paid < 0
   OR outstanding_amount < 0;
   
SELECT COUNT(*) AS negative_amounts
FROM bills
WHERE subtotal < 0
   OR tax_amount < 0
   OR total_amount < 0
   OR amount_paid < 0
   OR outstanding_amount < 0;
   
SELECT
    invoice_id,
    subtotal,
    tax_rate,
    tax_amount,
    ROUND(subtotal * tax_rate, 2) AS calculated_tax
FROM invoices
WHERE ROUND(subtotal * tax_rate, 2) <> tax_amount;

SELECT
    invoice_id,
    subtotal,
    tax_rate,
    tax_amount,
    ROUND(subtotal * tax_rate, 2) AS calculated_tax,
    tax_amount - ROUND(subtotal * tax_rate, 2) AS difference
FROM invoices
WHERE ROUND(subtotal * tax_rate, 2) <> tax_amount;

SELECT
    invoice_id,
    subtotal,
    tax_rate,
    tax_amount,
    total_amount,
    ROUND(subtotal + tax_amount, 2) AS calculated_total
FROM invoices
WHERE invoice_id IN ('INV0031', 'INV0047', 'INV0160');

SELECT COUNT(*) AS tax_mismatches
FROM bills
WHERE ROUND(subtotal * tax_rate, 2) <> tax_amount;

SELECT
    bill_id,
    subtotal,
    tax_rate,
    tax_amount,
    ROUND(subtotal * tax_rate, 2) AS calculated_tax,
    tax_amount - ROUND(subtotal * tax_rate, 2) AS difference
FROM bills
WHERE ROUND(subtotal * tax_rate, 2) <> tax_amount;

SELECT
    bill_id,
    subtotal,
    tax_amount,
    total_amount,
    ROUND(subtotal + tax_amount, 2) AS calculated_total
FROM bills
WHERE bill_id = 'BILL0101';

SELECT COUNT(*) AS invalid_tax_rates
FROM invoices
WHERE tax_rate < 0
   OR tax_rate > 1;
   
SELECT COUNT(*) AS invalid_tax_rates
FROM bills
WHERE tax_rate < 0
   OR tax_rate > 1;
   
------------------------------------------------------------------------------------------------
-- Missing values in Invoices ---
---------------------------------------------------------- 
SELECT
    COUNT(*) AS total_records,
    SUM(invoice_id IS NULL) AS missing_invoice_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(invoice_date IS NULL) AS missing_invoice_date,
    SUM(due_date IS NULL) AS missing_due_date,
    SUM(total_amount IS NULL) AS missing_total_amount,
    SUM(invoice_status IS NULL) AS missing_status
FROM invoices;
   
------------------------------------------------------------------------------------------------
-- Missing values in bills ---
---------------------------------------------------------- 
SELECT
    COUNT(*) AS total_records,
    SUM(bill_id IS NULL) AS missing_bill_id,
    SUM(vendor_id IS NULL) AS missing_vendor_id,
    SUM(bill_date IS NULL) AS missing_bill_date,
    SUM(due_date IS NULL) AS missing_due_date,
    SUM(total_amount IS NULL) AS missing_total_amount,
    SUM(bill_status IS NULL) AS missing_status
FROM bills;

---------------------------------------------------------------
-- validating whether invoice and bill records agree with their corresponding General Ledger transactions.
-- Identify transaction document types
SELECT
    document_type,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY document_type;

--------------------------------------------------------------------------
-- validate the debit and credit balance in the General Ledger---
--------------------------------------------------------------------------
SELECT
    SUM(debit) AS total_debit,
    SUM(credit) AS total_credit,
    SUM(debit) - SUM(credit) AS difference
FROM transactions;

-- Validate Individual Journal Entries
SELECT
    journal_entry_id,
    SUM(debit) AS total_debit,
    SUM(credit) AS total_credit
FROM transactions
GROUP BY journal_entry_id
HAVING SUM(debit) <> SUM(credit);

-- ---Check Referential Integrity
-- whether every transaction references an existing account in chart_of_accounts. 
SELECT COUNT(*) AS unmatched_accounts
FROM transactions t
LEFT JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_id IS NULL;

-- Validate Account Classification
-- Let's check how transactions are distributed across account types

SELECT
    c.account_type,
    COUNT(*) AS transaction_count
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id
GROUP BY c.account_type
ORDER BY transaction_count DESC;

-- Check for Transactions Without a Document Reference
-- We should ensure every transaction is linked to a valid source document.

SELECT
    COUNT(*) AS missing_document_reference
FROM transactions
WHERE document_id IS NULL;

----------------------------------------------------------------------------------------------------
-- validate invoice references.
----------------------------------------------------------------------------------------------------
SELECT COUNT(*) AS orphan_invoices
FROM transactions t
LEFT JOIN invoices i
    ON t.document_id = i.invoice_id
WHERE t.document_type = 'Invoice'
AND i.invoice_id IS NULL;

----------------------------------------------------------------------------------------------------
-- validate bill references.
----------------------------------------------------------------------------------------------------
SELECT COUNT(*) AS orphan_bills
FROM transactions t
LEFT JOIN bills b
    ON t.document_id = b.bill_id
WHERE t.document_type = 'Bill'
AND b.bill_id IS NULL;

SELECT COUNT(*) AS empty_document_ids
FROM transactions
WHERE TRIM(document_id) = '';

SELECT COUNT(*) AS document_ids_with_spaces
FROM transactions
WHERE document_id <> TRIM(document_id);

-- Document ID consistency

SELECT 
    document_id,
    COUNT(DISTINCT document_type) AS document_type_count
FROM transactions
GROUP BY document_id
HAVING COUNT(DISTINCT document_type) > 1;

SELECT *
FROM transactions
WHERE document_id = 'BILL0001';
-- check should be whether each document_id is associated with more than one vendor.
SELECT
    document_id,
    COUNT(DISTINCT vendor_id) AS vendor_count
FROM transactions
WHERE vendor_id IS NOT NULL
GROUP BY document_id
HAVING COUNT(DISTINCT vendor_id) > 1;

-- check whether a single journal_entry_id contains multiple document IDs. 
SELECT
    journal_entry_id,
    COUNT(DISTINCT document_id) AS document_count
FROM transactions
WHERE document_id IS NOT NULL
GROUP BY journal_entry_id
HAVING COUNT(DISTINCT document_id) > 1;

-- Does each journal entry have a consistent document type?
SELECT
    journal_entry_id,
    COUNT(DISTINCT document_type) AS type_count
FROM transactions
GROUP BY journal_entry_id
HAVING COUNT(DISTINCT document_type) > 1;

-- Check debit-credit balance for each journal entry 
SELECT
    journal_entry_id,
    SUM(debit) AS total_debit,
    SUM(credit) AS total_credit,
    SUM(debit) - SUM(credit) AS difference
FROM transactions
GROUP BY journal_entry_id
HAVING ABS(SUM(debit) - SUM(credit)) > 0.01;

-- Check for negative debit or credit values
 SELECT *
FROM transactions
WHERE debit < 0
   OR credit < 0;
   
SELECT
    COUNT(*) AS total_rows,
    SUM(debit IS NULL) AS null_debit_count,
    SUM(credit IS NULL) AS null_credit_count
FROM transactions;

SELECT COUNT(*) AS negative_amount_count
FROM transactions
WHERE debit < 0 OR credit < 0;

-- Check whether each transaction line has a valid account ID.
SELECT t.account_id
FROM transactions t
LEFT JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_id IS NULL;

SELECT COUNT(*) AS missing_journal_entry_ids
FROM transactions
WHERE journal_entry_id IS NULL
   OR TRIM(journal_entry_id) = '';