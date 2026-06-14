# Banking Transaction Analysis

## Project Overview

This project analyzes banking transaction data to identify customer spending patterns, transaction trends, and payment behavior using SQL, Excel, and Power BI.

## Tools Used

* MySQL
* SQL
* Microsoft Excel
* Power BI

## Dataset

The dataset contains banking transaction records with:

* Transaction ID
* Customer ID
* Transaction Date
* Transaction Type
* Amount
* Merchant
* Category
* City
* Payment Mode

## Objectives

* Analyze customer spending behavior
* Identify top spending categories
* Evaluate payment mode usage
* Compare city-wise transaction patterns
* Generate business insights using data visualization

## SQL Analysis Performed

### Total Transaction Amount

```sql
SELECT SUM(amount) AS total_spending
FROM transactions;
```

### Category-wise Spending

```sql
SELECT category,
SUM(amount) AS total_spending
FROM transactions
GROUP BY category
ORDER BY total_spending DESC;
```

### City-wise Spending

```sql
SELECT city,
SUM(amount) AS total_spending
FROM transactions
GROUP BY city
ORDER BY total_spending DESC;
```

### Payment Mode Analysis

```sql
SELECT payment_mode,
COUNT(*) AS total_transactions
FROM transactions
GROUP BY payment_mode
ORDER BY total_transactions DESC;
```

### Customer Spending Analysis

```sql
SELECT customer_id,
SUM(amount) AS total_spending
FROM transactions
GROUP BY customer_id
ORDER BY total_spending DESC;
```

## Key Insights

* Income transactions contributed the highest transaction value.
* Shopping and Electronics were major spending categories.
* Mumbai recorded the highest transaction activity.
* UPI was the most frequently used payment mode.
* Customer spending varied significantly across categories.

## Dashboard Features

* Total Transactions KPI
* Total Spending KPI
* Average Transaction Value KPI
* Category-wise Spending Chart
* City-wise Spending Chart
* Payment Mode Distribution
* Customer Spending Analysis

## Project Structure

Banking-Transaction-Analysis

├── Dataset

├── SQL

├── PowerBI

├── Images

└── README.md

## Author

Juhi Jain
Aspiring Data Analyst
