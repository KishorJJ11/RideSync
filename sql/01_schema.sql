CREATE DATABASE RideSyncDB;
USE  RideSyncDB;

CREATE TABLE Rider( riderId INT PRIMARY KEY AUTO_INCREMENT, 
firstName VARCHAR(50) NOT NULL, lastName VARCHAR(50), phone VARCHAR(15) NOT NULL);

CREATE TABLE Vehicle( vehicleId INT PRIMARY KEY AUTO_INCREMENT, plateNumber VARCHAR(20) NOT NULL UNIQUE, 
model VARCHAR(50) NOT NULL);

CREATE TABLE driver( driverID INT PRIMARY KEY AUTO_INCREMENT, firstName VARCHAR(50) NOT NULL, lastName VARCHAR(50),
vechicleId INT, status VARCHAR(20) DEFAULT 'Offline');

ALTER TABLE driver RENAME COLUMN vechicleId TO vehicleId;
ALTER TABLE driver RENAME COLUMN driverID TO driverId;

CREATE TABLE LocationPing(pingId BIGINT PRIMARY KEY AUTO_INCREMENT, driverId INT, 
latitude DECIMAL(9,6), longitude DECIMAL(9,6), recordedAt DATETIME(6), 
FOREIGN KEY (driverId) REFERENCES driver(driverId), INDEX idx_driver_recorded (driverId, recordedAt));

CREATE TABLE Trip (tripId INT PRIMARY KEY AUTO_INCREMENT, riderId INT, driverId INT, requestedAt DATETIME(6), 
matchedAt DATETIME(6), status VARCHAR(20) DEFAULT 'Requested', fare DECIMAL(10,2),
FOREIGN KEY (riderId) REFERENCES Rider(riderId), FOREIGN KEY (driverId) REFERENCES driver(driverId));

CREATE TABLE Rating(ratingId INT PRIMARY KEY AUTO_INCREMENT, tripId INT, stars INT CHECK(stars BETWEEN 1 AND 5), 
comment VARCHAR(200), FOREIGN KEY (tripId) REFERENCES Trip(tripId));
