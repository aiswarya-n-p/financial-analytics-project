use financial_analytics;

SELECT *
FROM chart_of_accounts;

---------------------------------------
----------- 1. Revenue--------------------
SELECT *
FROM chart_of_accounts
WHERE account_type = 'Revenue';

SELECT
    c.account_name,
    SUM(t.credit) AS total_credit,
    SUM(t.debit) AS total_debit,
    SUM(t.credit) - SUM(t.debit) AS net_revenue
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_type = 'Revenue'
GROUP BY c.account_name;

SELECT
    SUM(t.credit) - SUM(t.debit) AS total_revenue
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_type = 'Revenue';

---------------------------------------
----------- 2.Expense -------------------

SELECT *
FROM chart_of_accounts
WHERE account_type = 'Expense';

SELECT
    c.account_name,
    SUM(t.debit) AS total_debit,
    SUM(t.credit) AS total_credit,
    SUM(t.debit) - SUM(t.credit) AS net_expense
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_type = 'Expense'
GROUP BY c.account_name;


SELECT
    SUM(t.debit) - SUM(t.credit) AS total_expenses
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_type = 'Expense';

---------------------------------------
-- 3.Gross Profit 
---------------------------------------
-----------  Cost of Goods Sold(for gross profit calculation) 
SELECT
    SUM(t.debit) - SUM(t.credit) AS cost_of_goods_sold
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_id = 5000;

SELECT
    SUM(CASE WHEN c.account_type = 'Revenue'
        THEN t.credit - t.debit ELSE 0 END) AS total_revenue,

    SUM(CASE WHEN c.account_id = 5000
        THEN t.debit - t.credit ELSE 0 END) AS cogs,

    SUM(CASE WHEN c.account_type = 'Revenue'
        THEN t.credit - t.debit ELSE 0 END)
    -
    SUM(CASE WHEN c.account_id = 5000
        THEN t.debit - t.credit ELSE 0 END) AS gross_profit
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id;
    
    
SELECT
    SUM(t.debit) - SUM(t.credit) AS total_operating_expenses
FROM transactions t
JOIN chart_of_accounts c
    ON t.account_id = c.account_id
WHERE c.account_type = 'Expense'
AND c.account_id IN (5100, 5200, 5300, 5400, 5500, 5600);

    
    