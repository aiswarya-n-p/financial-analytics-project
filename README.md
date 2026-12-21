# Financial Analytics Project

## Project Overview

An end-to-end financial analytics project designed to analyse financial performance, profitability, and financial health using Excel, Python, MySQL, and Power BI.

The project transforms transaction-level financial data into structured datasets, validates the data using SQL, and presents key financial metrics through interactive Power BI dashboards.

## Business Problem

Financial transaction records do not always provide management with a consolidated view of business performance.

Without structured reporting, it can be difficult to monitor profitability, identify major expense categories, understand asset and liability positions, and evaluate short-term financial health.

## Project Objectives

- Prepare and organise financial datasets.
- Automate Excel-to-CSV conversion using Python.
- Import financial data into MySQL.
- Perform data quality and integrity checks using SQL.
- Analyse financial performance and financial health.
- Build interactive Power BI dashboards to support financial decision-making.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Source data preparation |
| Python | Excel-to-CSV automation |
| MySQL | Data storage and querying |
| SQL | Data validation and financial analysis |
| Power BI | Data modelling, DAX measures and dashboards |

## Dataset

The project uses simulated financial data covering January–December 2025.

The dataset includes:

- Transactions
- Chart of Accounts
- Customers
- Vendors
- Invoices
- Bills

## Project Workflow

1. **Data Preparation:** Organise financial records in Excel.
2. **Data Transformation:** Convert Excel sheets into individual CSV files using Python.
3. **Database Development:** Import the datasets into MySQL.
4. **Data Validation:** Perform primary-key, foreign-key and data quality checks using SQL.
5. **Financial Analysis:** Develop SQL queries to examine financial transactions and account balances.
6. **Dashboard Development:** Build an interactive Power BI report using data modelling and DAX.

## Power BI Dashboard
### Dashboard Previews

#### Financial Performance & Profitability

![Financial Performance](Screenshots/Financial_Performance.png)

#### Financial Health & Liquidity

![Financial Health](Screenshots/Financial_Health.png)

### Page 1 — Financial Performance & Profitability

Focuses on business profitability and expense patterns.

Key metrics and visualisations:
- Total Revenue
- Total Expenses
- Gross Profit
- Net Profit
- Net Profit Margin
- Monthly Revenue and Expense Trends
- Monthly Net Profit Trend
- Expense Distribution by Category

### Page 2 — Financial Health & Liquidity

Focuses on the organisation's financial position and short-term obligations.

Key metrics and visualisations:
- Current Ratio
- Quick Ratio
- Working Capital
- Cash Balance
- Accounts Receivable
- Receivables Share of Current Assets
- Asset Structure
- Liability Breakdown
- Account Balance Summary
- Equity Reconciliation

## Financial Validation

The project includes financial and data integrity checks, including:

- Primary-key and foreign-key validation.
- Data quality checks.
- Revenue less expenses equals net profit.
- Accounting equation reconciliation, including current-year profit in equity.

The full-year balance sheet reconciliation was verified with a difference of zero.

## Repository Structure

```text
Financial_Analytics_Project/
│
├── Dataset/
│   ├── Financial_Data_Project.xlsx
│   └── CSV_Files/
│
├── PowerBI/
│   └── Financial_Analytics.pbix
│
├── SQL/
│   └── SQL validation and analysis scripts
│
├── python/
│   └── excel_to_csv.py
│
├── .gitignore
└── README.md
```

## Project Note

This project uses simulated financial data for educational and portfolio demonstration purposes. It does not represent the financial records of an actual organisation.