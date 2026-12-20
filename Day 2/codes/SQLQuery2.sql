-- CREATED new table
CREATE TABLE persons(
		id INT NOT NULL,
		name VARCHAR(50) NOT NULL,
		dob DATE,
		phone VARCHAR(15),
		CONSTRAINT pk_persons PRIMARY KEY(id)
		)
