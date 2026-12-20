-- Update score to 300 and country to UK for customer table of id 2

UPDATE customers
		SET country = 'UK',
			score = 300
	WHERE id = 2
