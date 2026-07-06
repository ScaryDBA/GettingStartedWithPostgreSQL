-- Simplest SELECT statement
SELECT * FROM radio;

-- Defining the columns returned and schema
SELECT
	radio_id,
	radio_name,
	brand
FROM
	gear.radio;

-- Filtering results with WHERE clause
SELECT
	brand
FROM
	gear.radio
WHERE
	radio_id = 1;

--Using logical operators in WHERE clause
SELECT
	last_name
FROM
	people.operator
WHERE
	first_name = 'Grant'
	OR first_name = 'Howard';

-- Using JOIN to combine data from multiple tables
SELECT
	radio.radio_name,
	antenna.antenna_name
FROM
	gear.radio
JOIN gear.radio_antenna
ON
	radio.radio_id = radio_antenna.radio_id
JOIN gear.antenna
ON
	radio_antenna.antenna_id = antenna.antenna_id
WHERE
	radio.radio_id = 1;

--Cleaning things up by using table aliases
SELECT
	ol.callsign,
	ol.first_name,
	c.contact_date,
	c.freq_mhz,
	r.radio_name
FROM
	people.operator o
JOIN people.contact c 
ON
	o.operator_id = c.call_operator_id
JOIN people.operator ol 
ON
	c.logged_operator_id = ol.operator_id
JOIN gear.radio r 
ON
	c.radio_id = r.radio_id
WHERE
	o.callsign = 'KC1KCE';

-- Using ORDER BY to sort results
SELECT
	c.freq_mhz,
	r.radio_name
FROM
	people.contact c
JOIN gear.radio r 
ON
	c.radio_id = r.radio_id
ORDER BY
	c.freq_mhz;
 
-- Controlling ORDER direction and limiting rows returned
SELECT
	c.freq_mhz,
	r.radio_name
FROM
	people.contact c
JOIN gear.radio r 
ON
	c.radio_id = r.radio_id
ORDER BY
	c.freq_mhz DESC
LIMIT 5;



