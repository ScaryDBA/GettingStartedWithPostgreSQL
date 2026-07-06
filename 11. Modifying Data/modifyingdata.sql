-- Changing the last name of an operator
UPDATE
	people.operator
SET
	last_name = 'Smith'
WHERE
	callsign = 'GG7WXYZ';


-- Changing the first and last name of an operator
UPDATE 
	people.operator
SET
	first_name = 'Bob',
	last_name = 'McCall'
WHERE
	callsign = 'VK39AA';

--adding data to be deleted
INSERT
	INTO
	gear.antenna
(antenna_name)
VALUES
('End fed half wave'),
('Dipole'),
('Fan');

-- Deleting data from the antenna table
DELETE
FROM
	gear.antenna
WHERE
	antenna_name = 'Fan';

-- Generating a foreign key error
DELETE
FROM
	gear.antenna
WHERE
	antenna_id = 1;

-- Deleting multiple rows from the antenna table
DELETE
FROM
	gear.antenna
WHERE
	antenna_id > 5;


