@'
# RideSync — Agile & Scrum Artifacts (Days 3–4)

## 1. Product Vision
*For UrbanGo Mobility dispatchers and commuters who need fast, reliable ride matching, **RideSync** is a real-time dispatch and live tracking backend that streams driver locations, prevents double-booking, and monitors zone-level supply/demand—unlike the legacy 60-second polling system, it guarantees sub-3-second matching under high concurrency.*

## 2. Prioritized Product Backlog (Epics & User Stories)
| Story ID | Epic | User Story | Priority (MoSCoW) | Story Points |
| :--- | :--- | :--- | :--- | :--- |
| **US-01** | Database Layer | As a developer, I want a normalized `RideSyncDB` schema with PKs, FKs, constraints, and indexes, so that ride and GPS data remain consistent and fast to query. | Must Have | 5 |
| **US-02** | Database Layer | As a dispatcher, I want SQL views, reporting queries, and transactional stored procedures, so that driver matching is atomic and reporting is accurate. | Must Have | 5 |
| **US-03** | Domain Model | As a developer, I want encapsulated Java entity classes and polymorphic `FareStrategy` pricing, so that standard and surge fares work without type-checking. | Must Have | 5 |
| **US-04** | Real-Time Pipeline | As a system operator, I want simulated GPS streams, stale-driver sweeps, and concurrent zone aggregation, so that live supply/demand stays accurate. | Must Have | 8 |
| **US-05** | Integration & Testing | As a QA engineer, I want JDBC persistence, a live console dashboard, and 25+ JUnit 5 tests (including < 3s latency check), so that the system is production-ready. | Must Have | 8 |

## 3. Sample Acceptance Criteria (Given / When / Then)
* **US-01 (Database Schema):**
  * **Given** `01_schema.sql` is executed on MySQL 8.4, **When** a rating with `Stars = 6` or a trip with an invalid `DriverID` is inserted, **Then** the database rejects the insert with a constraint violation error.
* **US-02 (Atomic Match):**
  * **Given** a driver is `Online` and a trip is `Requested`, **When** `sp_match_driver` is executed, **Then** the driver's status becomes `OnTrip` and the trip status becomes `Matched` in a single transaction, or both roll back on error.

## 4. Definition of Ready (DoR) & Definition of Done (DoD)
* **Definition of Ready (DoR):** Story follows *As a / I want / So that* format, has clear Given/When/Then acceptance criteria, is estimated in story points, and has no unresolved dependencies.
* **Definition of Done (DoD):** Code/SQL runs without errors on MySQL 8.4 / JDK 25, passes all verification/unit tests, follows naming conventions, is peer-reviewed via PR, and is committed with a sprint tag.

## 5. Sprint 1 Backlog (Database Layer — Days 5–10)
* **Sprint 1 Goal:** *Deliver a verified, normalized `RideSyncDB` schema in MySQL 8.4 with seed data, analytical reports, views, transactional stored procedures, cursors, and triggers.*
* **Committed Tasks:**
  1. `S1-T1`: Repo & folder structure setup
  2. `S1-T2`: ER Diagram (6 entities, 4 relationships)
  3. `S1-T3`: DDL script (`01_schema.sql`)
  4. `S1-T4`: Seed data (`02_seed_data.sql` — 10+ rows/table, 200+ in `LocationPing`)
  5. `S1-T5`: Constraint verification (`03_verification.sql`)
  6. `S1-T6`: Reports, Views, Stored Procedures, Cursor & Triggers (`04` to `09` SQL scripts)

## 6. Impediment Log & Sprint 0 Retrospective
* **Impediment Logged:** Generating 200+ realistic `LocationPing` rows manually is error-prone. **Resolution:** Use a MySQL Stored Procedure loop to auto-generate 200+ timestamped pings across active drivers.
* **Retrospective Action Items:**
  * *Keep:* Writing verification queries immediately after DDL to catch constraint bugs early.
  * *Improve:* Commit every SQL increment separately instead of one large commit at the end of the sprint.
'@ | Out-File -FilePath docs\02_agile_artifacts.md -Encoding utf8