--fundamental INSERT statement
INSERT INTO gear.antenna 
(antenna_name)
VALUES
('Rubber duck');

--DO NOT RUN THIS ONE
--You can override an IDENTITY column just by specifying a value
--If that added value is higher than the current identity value, you're likely to get errors
INSERT INTO gear.antenna 
(antenna_id,antenna_name)
VALUES
(2,'Signal Stick');


--INSERT without a column list
INSERT INTO gear.antenna 
VALUES
(DEFAULT, 'Signal Stick');


--INSERT with more than one value
INSERT INTO gear.antenna 
(antenna_name)
VALUES
('ZBM2 All Weather Whip'),
('Maximus'),
('771');

-- quit psql
\q


