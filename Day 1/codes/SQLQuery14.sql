-- Get two most recent orders
SELECT top 2*
FROM orders
ORDER BY order_date DESC