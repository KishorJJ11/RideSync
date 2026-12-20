USE RideSyncDB;

-- 1. UNIQUE Constraint Test
INSERT INTO Vehicle (plateNumber, model) VALUES ('TN01B1099', 'Tata Nexon');

INSERT INTO Vehicle (plateNumber, model) VALUES ('TN01B1001', 'Duplicate Car');


-- 2. DEFAULT Constraint Test
INSERT INTO driver (firstName, lastName, vehicleId) VALUES ('Test', 'Driver', 11);
SELECT driverId, firstName, status FROM driver WHERE firstName = 'Test';

INSERT INTO Trip (riderId, requestedAt) VALUES (1, NOW(6));
SELECT tripId, riderId, status FROM Trip ORDER BY tripId DESC LIMIT 1;


-- 3. FOREIGN KEY Constraint Test
INSERT INTO Trip (riderId, driverId, requestedAt, status)
VALUES (1, 2, NOW(6), 'Matched');

INSERT INTO Trip (riderId, driverId, requestedAt, status)
VALUES (1, 999, NOW(6), 'Matched');


-- 4. CHECK Constraint Test
INSERT INTO Rating (tripId, stars, comment) VALUES (1, 5, 'Verification test valid');

INSERT INTO Rating (tripId, stars, comment) VALUES (1, 6, 'Invalid star rating');


-- 5. Cleanup
DELETE FROM Rating WHERE comment = 'Verification test valid';
DELETE FROM Trip WHERE tripId > 12;
DELETE FROM driver WHERE firstName = 'Test' AND lastName = 'Driver';
DELETE FROM Vehicle WHERE plateNumber = 'TN01B1099';


SET SQL_SAFE_UPDATES = 0;

DELETE FROM Rating WHERE comment = 'Verification test valid';
DELETE FROM Trip WHERE tripId > 12;
DELETE FROM driver WHERE firstName = 'Test' AND lastName = 'Driver';
DELETE FROM Vehicle WHERE plateNumber = 'TN01B1099';

SET SQL_SAFE_UPDATES = 1;