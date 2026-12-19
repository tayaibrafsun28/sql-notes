SELECT country, 
SUM(score) AS total
FROM customers
GROUP BY country