-- Update score 0 to 250 in customer table of id 5

UPDATE customers
		SET score = 250
	WHERE id = 5

SELECT *
FROM customers