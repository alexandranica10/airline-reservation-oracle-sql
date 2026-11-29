## Interactive Dashboard (Tableau Public)

Explore the live interactive dashboard on **[Tableau Public]([https://public.tableau.com/app/profile/link-ul-tau](https://public.tableau.com/app/profile/alexandra.nica/viz/AirlinePricingPassengerSegmentationAnalytics/Dashboard1?publish=yes))** to filter airline revenues, dynamic pricing curves, Gradient Boosting predictions, and K-Means passenger segments.

![Tableau Interactive Dashboard](docs/tableau_dashboard.png)
# Airline Reservation & Flight Operations Database (Oracle SQL)

![Oracle SQL](https://img.shields.io/badge/Database-Oracle%20SQL-F80000?style=flat&logo=oracle&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-success?style=flat)
![License](https://img.shields.io/badge/License-MIT-blue?style=flat)

A relational database system designed in **Oracle SQL** to manage airline companies, flight routes, multi-generational passenger hierarchies, flight schedules, and ticket bookings. Beyond standard CRUD operations, the schema enforces domain-specific aviation business rules directly through declarative constraints and includes 26 analytical, hierarchical, and compliance-audit queries.

---

## Database Architecture (ERD)

![Entity Relationship Diagram](docs/erd.png)

### Core Entities
* **`companies`**: Stores airline metadata and validated contact details.
* **`routes`**: Manages origin/destination pairs, flight distances, and prevents duplicate or circular routes.
* **`passengers`**: Models travelers with a **self-referencing hierarchy** (`companion_id`) supporting multi-level family/guardian relationships.
* **`flights`**: Tracks schedules, seat capacity, operational statuses (`Scheduled`, `Boarding`, `Departed`, `Landed`, `Cancelled`, `Delayed`), and prevents duplicate flight numbers on the same date.
* **`tickets`**: Connects passengers to flights while validating seat formats, fare tiers, baggage allowances, and seat uniqueness.

---

## Business Rules Enforced at Schema Level

1. **Minor Companion Mandate:** Passengers under 18 years old (`age < 18`) cannot be registered without a valid `companion_id` and `relationship` (`ck_pass_minor_comp`, `ck_pass_companion`).
2. **Marital Status Validation:** A passenger registered with the relationship `'Spouse'` must be at least 18 years old (`ck_pass_rel_age`).
3. **Aircraft Seat Grid Validation:** Seat numbers must follow a strict 3-character format (`01`–`45` row, `A`–`F` seat letter) and cannot be double-booked on the same flight (`ck_tkt_seat_fmt`, `uq_tkt_flight_seat`).
4. **Class-Based Pricing & Baggage Policies:**
   * `Economy`: Minimum fare `30.00`, checked baggage `0–32 kg`.
   * `Business`: Minimum fare `200.00`, minimum `20 kg` checked baggage included.
   * `First`: Minimum fare `400.00`, minimum `20 kg` checked baggage included.
5. **Temporal Integrity:** Arrival date/time must strictly follow departure date/time (`ck_flt_date_time`).

---

## Project Structure

| File | Description |
| :--- | :--- |
| `sql/01_schema.sql` | Clean DDL script creating all 5 tables, primary/foreign keys, unique keys, and `CHECK` constraints. |
| `sql/02_seed_data.sql` | Populates the database with 15 airlines, 15 routes, 15 passengers (3-level hierarchy), 15 flights, and 18 tickets. |
| `sql/03_transactions_and_admin.sql` | Demonstrates `UPDATE` with subqueries, `MERGE` upserts, `SAVEPOINT`/`ROLLBACK TO`, `FLASHBACK TABLE`, and data dictionary inspection (`USER_CONSTRAINTS`). |
| `sql/04_analytical_queries.sql` | 26 SQL queries covering `ROLLUP`/`CUBE`, hierarchical queries (`CONNECT BY`, `CONNECT_BY_ROOT`, `SYS_CONNECT_BY_PATH`), relational division (`NOT EXISTS`), set operators, load factor metrics, and minor-seating compliance audits. |

---

## Key SQL Highlights

* **Hierarchical Queries (`CONNECT BY`):** Top-down and bottom-up traversal of family/companion trees (`SYS_CONNECT_BY_PATH`, `CONNECT_BY_ISLEAF`) combined with CTEs (`WITH`) to calculate consolidated group spending.
* **Same-Side Aisle Seating Audit:** Verifies whether minors and their designated companions are seated on the same row and on the same side of the aircraft aisle (`AB`, `BC`, `DE`, `EF`).
* **Multidimensional Reporting:** Uses `ROLLUP`, `CUBE`, and `GROUPING()` to aggregate revenue and baggage weight across cabin classes and flight statuses.
* **Relational Division:** Identifies airlines operating flights across all routes targeting a specific destination using double `NOT EXISTS`.

---

## How to Run

1. Open **Oracle SQL Developer**, **Oracle Database XE**, or **Oracle Live SQL**.
2. Execute the scripts in sequential order:
   ```sql
   @sql/01_schema.sql
   @sql/02_seed_data.sql
   @sql/03_transactions_and_admin.sql
   @sql/04_analytical_queries.sql
