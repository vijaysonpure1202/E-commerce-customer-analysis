
# Total Revenue
SELECT SUM(amount) AS total_revenue
FROM orders;

 # Total Customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM orders;

# Top 10 Customers
SELECT
    customer_id,
    SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

# Average Order Value
SELECT
    AVG(amount) AS average_order_value
FROM orders;

# Revenue by Category
SELECT
    p.category,
    SUM(o.amount) AS revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

# Monthly Revenue
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS revenue
FROM orders
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY year, month;

# Repeat Customers
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(DISTINCT order_id) > 1;
