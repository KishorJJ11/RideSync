@'
# RideSync — Problem Framing & Data Structure Decisions (Days 1–2)

## 1. Business Problem Statement
**UrbanGo Mobility** operates an on-demand ride-hailing service across a mid-size metro area. Currently, driver locations are polled once every 60 seconds, and ride matching performs a full table scan to find the nearest available driver. This causes stale location data, high matching latency, and race conditions where two riders can be matched to the same driver.

**RideSync** solves this by building a real-time, console-based dispatch and live tracking backend that:
* Streams driver GPS pings every 2–3 seconds.
* Partitions available drivers by geographic zone for fast lookup.
* Uses atomic claiming to prevent double-matching.
* Provides a live per-zone supply/demand view for pricing and incentives.
* Keeps end-to-end match latency under 3 seconds under a load of 200 concurrent ride requests against 500 online drivers.

## 2. Core Entities
1. **Rider** — Passenger requesting trips (`RiderID`, `FirstName`, `LastName`, `Phone`).
2. **Driver** — Service provider (`DriverID`, `FirstName`, `LastName`, `VehicleID`, `Status`).
3. **Vehicle** — Car assigned to a driver (`VehicleID`, `PlateNumber`, `Model`).
4. **LocationPing** — Continuous GPS coordinates streamed by active drivers (`PingID`, `DriverID`, `Latitude`, `Longitude`, `RecordedAt`).
5. **Trip** — Ride lifecycle record from request to completion (`TripID`, `RiderID`, `DriverID`, `RequestedAt`, `MatchedAt`, `Status`, `Fare`).
6. **Rating** — Post-trip feedback (`RatingID`, `TripID`, `Stars`, `Comment`).

## 3. Algorithm & Data Structure Decision Table
| Core Operation | Chosen Data Structure / Algorithm | Time Complexity | Justification |
| :--- | :--- | :--- | :--- |
| Zone-based driver lookup | `ConcurrentHashMap<String, Set<Driver>>` | O(1) average | Avoids full-table scan; partitions drivers by zone for instant thread-safe lookup. |
| Incoming GPS ping buffer | `ArrayBlockingQueue<LocationPing>` | O(1) enqueue/dequeue | Bounded thread-safe queue handles backpressure from 500+ concurrent driver producers. |
| Pending ride request queue | `Queue<Trip>` / `PriorityQueue<Trip>` | O(1) / O(log n) | Processes ride requests in FIFO or priority order without losing requests during spikes. |
| Duplicate driver / active check | `HashSet<Integer>` | O(1) average | Fast membership check to prevent duplicate driver registrations or double-claims. |
| Low-supply zone ranking | `List` + `Comparator` (`Collections.sort` / Stream `sorted`) | O(k log k) | Sorts k zones ascending by available driver count to return `topN` surge zones. |
| Stale-driver detection | Linear scan with timestamp filter (`Stream.filter`) | O(n) | Runs every 15s on active drivers (n) to flag pings older than 60 seconds as `Offline`. |
'@ | Out-File -FilePath docs\01_problem_framing.md -Encoding utf8