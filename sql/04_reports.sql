USE RideSyncDB;

-- 1. Completed Trips Detailed Report (Multi-Table JOIN)
SELECT 
    t.tripId,
    CONCAT(r.firstName, ' ', COALESCE(r.lastName, '')) AS RiderName,
    CONCAT(d.firstName, ' ', COALESCE(d.lastName, '')) AS DriverName,
    v.model AS VehicleModel,
    t.fare,
    rt.stars,
    rt.comment
FROM Trip t
JOIN Rider r ON t.riderId = r.riderId
JOIN driver d ON t.driverId = d.driverId
JOIN Vehicle v ON d.vehicleId = v.vehicleId
LEFT JOIN Rating rt ON t.tripId = rt.tripId
WHERE t.status = 'Completed'
ORDER BY t.tripId;


-- 2. Driver Performance & Earnings Report (GROUP BY + Aggregates)
SELECT 
    d.driverId,
    CONCAT(d.firstName, ' ', COALESCE(d.lastName, '')) AS DriverName,
    d.status,
    COUNT(t.tripId) AS CompletedTrips,
    COALESCE(SUM(t.fare), 0.00) AS TotalEarnings,
    ROUND(AVG(rt.stars), 2) AS AvgRating
FROM driver d
LEFT JOIN Trip t ON d.driverId = t.driverId AND t.status = 'Completed'
LEFT JOIN Rating rt ON t.tripId = rt.tripId
GROUP BY d.driverId, d.firstName, d.lastName, d.status
ORDER BY TotalEarnings DESC;


-- 3. Average Match Time in Seconds (Date/Time Function)
SELECT 
    COUNT(*) AS MatchedTrips,
    ROUND(AVG(TIMESTAMPDIFF(MICROSECOND, requestedAt, matchedAt) / 1000000), 2) AS AvgMatchTimeSeconds
FROM Trip
WHERE matchedAt IS NOT NULL;


-- 4. Latest GPS Location for Each Online Driver (Uses Composite Index)
SELECT 
    d.driverId,
    CONCAT(d.firstName, ' ', COALESCE(d.lastName, '')) AS DriverName,
    lp.latitude,
    lp.longitude,
    lp.recordedAt AS LastPingTime
FROM driver d
JOIN LocationPing lp ON d.driverId = lp.driverId
WHERE d.status = 'Online'
  AND lp.recordedAt = (
      SELECT MAX(lp2.recordedAt)
      FROM LocationPing lp2
      WHERE lp2.driverId = d.driverId
  )
ORDER BY d.driverId;


-- 5. Fleet Status Breakdown (Operational Summary)
SELECT 
    status,
    COUNT(*) AS DriverCount
FROM driver
GROUP BY status;