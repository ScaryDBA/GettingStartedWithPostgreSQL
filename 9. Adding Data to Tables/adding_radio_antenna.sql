-- Insert every radio paired with every antenna.
INSERT INTO gear.radio_antenna
(radio_id, antenna_id)
SELECT r.radio_id, a.antenna_id
FROM gear.radio r
CROSS JOIN gear.antenna a;

-- Verify the results
SELECT r.radio_name, a.antenna_name
FROM gear.radio_antenna ra
JOIN gear.radio r ON r.radio_id = ra.radio_id
JOIN gear.antenna a ON a.antenna_id = ra.antenna_id
ORDER BY r.radio_name, a.antenna_name;
