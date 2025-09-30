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


UPDATE sales_data
SET
  signup_date = TO_DATE(signup_date::TEXT, 'DD-MM-YYYY'),
  order_date = TO_DATE(order_date::TEXT, 'DD-MM-YYYY'),
  review_date = TO_DATE(review_date::TEXT, 'DD-MM-YYYY');

SELECT signup_date, pg_typeof(signup_date) FROM sales_data LIMIT 5;


SELECT
  EXTRACT(YEAR FROM order_date) AS year,
  EXTRACT(MONTH FROM order_date) AS month,
  SUM(quantity * unit_price) AS total_revenue,
  COUNT(DISTINCT order_id) AS order_volume
FROM
  sales_data
WHERE
  order_status = 'Completed'  -- filter only completed orders
  AND EXTRACT(YEAR FROM order_date) = 2023  -- filter specific year
GROUP BY
  EXTRACT(YEAR FROM order_date),
  EXTRACT(MONTH FROM order_date)
ORDER BY
  year, month;


