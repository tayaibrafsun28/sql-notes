SELECT 
	country,
	SUM(score) AS total_score,
	COUNT(id) AS total_customer
FROM customers
GROUP BY country

