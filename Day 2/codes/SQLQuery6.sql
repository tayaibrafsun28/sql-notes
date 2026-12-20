-- Update dob for all NULL values

UPDATE persons
	SET dob = '2002-10-28'
	WHERE dob IS NULL