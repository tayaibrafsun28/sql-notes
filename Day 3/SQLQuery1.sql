USE MyDatabase

-- All from customers table

SELECT *
FROM customers

-- Return the 3 countries with the highest total score, showing the country and the total.

SELECT TOP 3 country, SUM(score) AS total_score
FROM customers
GROUP BY country
ORDER BY SUM(score) DESC;

-- Return the number of customers per country, only for countries with more than 1 customer, sorted from most to fewest.

SELECT country, COUNT(id) AS number_of_customer
FROM customers
GROUP BY country
HAVING COUNT(id) > 1
ORDER BY COUNT(id) DESC;

-- Return the unique list of countries that have at least one customer with a score above 500.

SELECT DISTINCT country
FROM customers
WHERE score > 500

-- Return the 2 lowest-scoring customers who are not from Germany.

SELECT TOP 2 *
FROM customers
WHERE country != 'Germany' AND score IS NOT NULL
ORDER BY score ASC

-- Return the average score per country, ignoring scores of 0, keeping only countries with an average above 400, sorted from highest to lowest.

SELECT country, AVG(score) AS avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 400
ORDER BY AVG(score) DESC;

-- ALL from order table

SELECT *
FROM orders

-- Insert two new rows into orders in a single statement.

INSERT INTO orders (order_id, customer_id,order_date,sales)
			VALUES
			(1004, 4, '2021-07-23', 27),
			(1005, 6, '2021-08-13', 37)

-- Change the score of every customer from the USA to 500, but first write the query you'd run to preview which rows will be affected.

SELECT *
FROM customers
WHERE country = 'USA'

UPDATE customers
 SET score = 500
 WHERE country = 'USA'


-- Delete all orders placed before '2021-09-01'.

DELETE FROM orders
WHERE order_date < '2021-09-01'





	
	


