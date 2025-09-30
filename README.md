# 📊 Sales Trend Analysis Using PostgreSQL

## 📝 Project Overview

This project analyzes **monthly revenue and order volume** from a fictional sales dataset using SQL in PostgreSQL via pgAdmin 4. The goal is to identify sales trends across time, enabling better business decision-making.

---

## 🧰 Tools Used

- PostgreSQL
- pgAdmin 4
- SQL (queries + aggregations)
- CSV data file

---

## 📁 Dataset Description

The dataset contains customer, order, and product information. Key columns include:

| Column Name       | Description                        |
|-------------------|------------------------------------|
| order_date        | Date when the order was placed     |
| order_id          | Unique ID of the order             |
| quantity          | Number of items ordered            |
| unit_price        | Price per item                     |
| order_status      | Status of the order (e.g. Completed) |
| customer_id       | Customer identifier                |
| country           | Customer's country                 |

---

## 🔍 Objective

Analyze:

- 📅 **Monthly revenue** (total sales amount)
- 📦 **Monthly order volume** (number of orders)

For completed orders in the year **2023**.

---

## 📥 Data Import Steps (pgAdmin)

1. **Create the table**:

```sql
CREATE TABLE sales_data (
    customer_id TEXT,
    first_name TEXT,
    last_name TEXT,
    gender TEXT,
    age_group TEXT,
    signup_date DATE,
    country TEXT,
    product_id TEXT,
    product_name TEXT,
    category TEXT,
    quantity INTEGER,
    unit_price NUMERIC,
    order_id TEXT,
    order_date DATE,
    order_status TEXT,
    payment_method TEXT,
    rating INTEGER,
    review_text TEXT,
    review_id TEXT,
    review_date DATE
);
## 📈 SQL Query: Monthly Revenue & Order Volume (2023)
SELECT
  EXTRACT(YEAR FROM order_date) AS year,
  EXTRACT(MONTH FROM order_date) AS month,
  SUM(quantity * unit_price) AS total_revenue,
  COUNT(DISTINCT order_id) AS order_volume
FROM
  sales_data
WHERE
  order_status = 'Completed'
  AND EXTRACT(YEAR FROM order_date) = 2023
GROUP BY
  EXTRACT(YEAR FROM order_date),
  EXTRACT(MONTH FROM order_date)
ORDER BY
  year, month;

## Sample Output
| year | month | total_revenue | order_volume |
| ---- | ----- | ------------- | ------------ |
| 2023 | 1     | 1500.00       | 12           |
| 2023 | 2     | 1800.50       | 15           |
| 2023 | 3     | 2100.75       | 18           |

## ✅ Deliverables

sales_analysis.sql – SQL script with the full query

monthly_results.csv – Exported results from pgAdmin (Data Output → Right click → Export)

README.md – This file

## 🙋‍♂️ Author

* Created by Harikishan S.P
* Email: hk9070689@gmail.com
