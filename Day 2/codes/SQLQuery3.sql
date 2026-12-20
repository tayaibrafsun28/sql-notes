-- Insert data from customer table to person table 
INSERT INTO persons(id, first_name,dob,phone)
SELECT id, first_name, NULL, 'Unknown'
FROM customers

SELECT *
FROM persons

