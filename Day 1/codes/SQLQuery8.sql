SELECT country,
COUNT(id) AS number_of_customer,
AVG(score) AS avarage
FROM customers
WHERE score>400
GROUP BY country
