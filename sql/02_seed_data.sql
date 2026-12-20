
INSERT INTO Vehicle(plateNumber, model) VALUES ('TN01B1001','Maruthi Suzuki Dzire'),
('TN01B1002','Hyundai Aura'),('TN01B1003','Maruthi Dzire'),('TN01B1004','Honda Amaze'),
('TN01B1005','Swift'),('TN01B1006','BMW m2'),('TN01B1007','Audi'),
('TN01B1008', 'RollsRoyce'),('TN01B1009','Porsche'),('TN01B1010','Hyundai i20');

INSERT INTO Rider (firstName, lastName, phone) VALUES ('Kishor','J J','7894563215'),
('Aarav', null,'7894565497'),('Priya','Suresh','7894569746'),('Rohan','Murali','7894564878'),
('Ananya','Singh','7894578878'),('Vikram', null,'7894567999'),('Meera','Reddy','7894502168'),
('Kabira','Chopra','9978563215'),('Neha','Khan','7877887215'),('Arjun','Reddy','9714563215');

INSERT INTO driver(firstName, lastName, vehicleId, status) VALUES ('Royalty','Bridges',1,DEFAULT),
('Mohammed','Avila',2,'Online'),('Amiyah','Gregory',3,'Online'),('Etta','Blackwell',4,'OnTrip'),
('Marcellus','Navarro',5,DEFAULT),('Winter','Dean',6,'Online'),('Solomon','Farrell',7,'OnTrip'),
('Jamie','McMahon',8,'Online'),('Conor','Solomon',9,'Online'),('Crystal','Bowen',10,'OnTrip');

INSERT INTO Trip (riderId, driverId, requestedAt, matchedAt, status, fare) VALUES
(1, 2, '2026-12-20 08:10:00.120000', '2026-12-20 08:10:02.450000', 'Completed', 245.50),
(2, 3, '2026-12-20 08:25:15.000000', '2026-12-20 08:25:16.800000', 'Completed', 180.00),
(3, 6, '2026-12-20 08:40:30.500000', '2026-12-20 08:40:32.100000', 'Completed', 320.75),
(4, 8, '2026-12-20 09:05:10.250000', '2026-12-20 09:05:11.900000', 'Completed', 150.00),
(5, 9, '2026-12-20 09:20:00.000000', '2026-12-20 09:20:02.300000', 'Completed', 410.00),
(6, 2, '2026-12-20 09:45:12.600000', '2026-12-20 09:45:14.150000', 'Completed', 275.25),
(7, 3, '2026-12-20 10:00:05.000000', '2026-12-20 10:00:07.400000', 'Completed', 195.00),
(8, 6, '2026-12-20 10:15:40.300000', '2026-12-20 10:15:41.950000', 'Completed', 520.00),
(9, 8, '2026-12-20 10:30:22.100000', '2026-12-20 10:30:24.000000', 'Completed', 160.50),
(10, 9, '2026-12-20 10:50:00.000000', '2026-12-20 10:50:01.750000', 'Completed', 340.00),
(1, 4, '2026-12-20 11:10:00.000000', '2026-12-20 11:10:02.100000', 'Matched', NULL),
(2, NULL, '2026-12-20 11:20:00.000000', NULL, DEFAULT, NULL);

INSERT INTO Rating (tripId, stars, comment) VALUES
(1, 5, 'Smooth ride and very polite driver.'),
(2, 4, 'Good driving, reached on time.'),
(3, 5, 'Clean car and great AC.'),
(4, 3, 'Average experience, took a longer route.'),
(5, 5, 'Fast pickup and safe driving.'),
(6, 2, 'Driver arrived late and car was slightly messy.'),
(7, 4, 'Comfortable ride, friendly driver.'),
(8, 5, 'Excellent service, highly recommended!'),
(9, 1, 'Very rash driving and rude behaviour.'),
(10, 4, 'Nice trip overall, smooth drop-off.');



DELIMITER //

DROP PROCEDURE IF EXISTS sp_seed_location_pings //

CREATE PROCEDURE sp_seed_location_pings()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 220 DO
        INSERT INTO LocationPing (driverId, latitude, longitude, recordedAt)
        VALUES (
            ((i - 1) % 10) + 1,
            ROUND(13.0827 + (RAND() * 0.05), 6),
            ROUND(80.2707 + (RAND() * 0.05), 6),
            NOW(6) - INTERVAL (i * 2) SECOND
        );
        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

-- Procedure call panni 220 rows insert pannu
CALL sp_seed_location_pings();

-- Verify count
SELECT COUNT(*) AS TotalPings FROM LocationPing;