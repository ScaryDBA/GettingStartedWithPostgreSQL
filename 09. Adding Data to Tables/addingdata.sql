-- Adding radios
INSERT INTO gear.radio 
(radio_name,brand)
VALUES
('Maverick','BridgeCom Systems'),
('DM32-UV','Baofeng'),
('FT3D','Yaesu');

-- Insert every radio paired with every antenna.
INSERT INTO gear.radio_antenna
(radio_id, antenna_id)
SELECT r.radio_id, a.antenna_id
FROM gear.radio r
CROSS JOIN gear.antenna a;

--creating radio operators
INSERT INTO people.operator
(first_name, last_name, callsign)
VALUES
('Grant','Fritchey','KC1KCE'),
('Reginald','Snodgrass','GG7WXYZ'),
('Horst','Gunderheim','DD8AAAAB'),
('GDay','Mate','VK39AA'),
('Howard','Hawkins','K5ABCD');


--creating QSOs
INSERT INTO people.contact 
(call_operator_id,logged_operator_id,freq_mhz,contact_date,radio_id)
VALUES
(1,2,146.5,'7/2/2026 13:33',1),
(1,3,146.5,'7/2/2026 13:35',1),
(1,4,146.5,'7/2/2026 13:38',1),
(1,5,146.5,'7/2/2026 13:39',1),
(2,1,446.0,'7/1/2026 08:45',3),
(4,1,147.5,'7/3/2026 17:33',2),
(4,2,147.5,'7/4/2026 17:33',2),
(4,3,147.5,'7/5/2026 17:33',2),
(4,5,147.5,'7/2/2026 10:22',2),
(5,2,462.375,'7/2/2026 10:25',1);
