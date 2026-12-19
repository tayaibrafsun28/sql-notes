USE MyDatabase

SELECT country,  
AVG(score) AS average
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430