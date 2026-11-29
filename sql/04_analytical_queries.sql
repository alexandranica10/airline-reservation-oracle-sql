-- ============================================================================
-- 04_analytical_queries.sql
-- Business Intelligence, Hierarchical Traversal, Set Operations & Audits
-- ============================================================================

-- 1. Comparison operators (BETWEEN, LIKE, IN)
-- Retrieve Economy or Business window seats (A or F) priced between 100 and 350.
SELECT ticket_id, passenger_id, flight_id, seat_number, class, price, checked_baggage_kg
FROM tickets
WHERE class IN ('Economy', 'Business')
  AND price BETWEEN 100 AND 350
  AND (seat_number LIKE '%A' OR seat_number LIKE '%F')
ORDER BY price DESC;

-- 2. Five-table INNER JOIN
-- Full reservation manifest joining passengers, flights, airlines, routes, and tickets.
SELECT p.last_name || ' ' || p.first_name AS passenger,
       f.flight_number,
       c.company_name,
       r.departure_city || ' -> ' || r.arrival_city AS route,
       t.class,
       t.price,
       t.checked_baggage_kg,
       f.departure_date
FROM tickets t
JOIN passengers p ON t.passenger_id = p.passenger_id
JOIN flights f    ON t.flight_id = f.flight_id
JOIN companies c  ON f.company_id = c.company_id
JOIN routes r     ON f.route_id = r.route_id
ORDER BY f.departure_date, passenger;

-- 3. Left Outer Join (Oracle (+) syntax)
-- List all airlines and their scheduled flight counts, including inactive carriers.
SELECT c.company_id,
       c.company_name,
       c.country,
       COUNT(f.flight_id) AS flight_count
FROM companies c, flights f
WHERE c.company_id = f.company_id(+)
GROUP BY c.company_id, c.company_name, c.country
ORDER BY flight_count DESC, c.company_name;

-- 4. ANSI FULL OUTER JOIN
-- Display all airlines alongside all flights in the system.
SELECT NVL(c.company_name, 'Unassigned Airline') AS company,
       NVL(f.flight_number, 'No Flight Scheduled') AS flight_number,
       f.departure_date,
       f.flight_status
FROM companies c
FULL OUTER JOIN flights f ON c.company_id = f.company_id
ORDER BY company, f.departure_date;

-- 5. Self-Join on passengers
-- List accompanied travelers alongside their designated companion and emergency phone.
SELECT p.last_name || ' ' || p.first_name AS accompanied_passenger,
       p.age,
       comp.last_name || ' ' || comp.first_name AS companion,
       p.relationship,
       comp.phone AS companion_phone
FROM passengers p
JOIN passengers comp ON p.companion_id = comp.passenger_id
ORDER BY companion, accompanied_passenger;

-- 6. Group functions with HAVING
-- Airlines generating more than 250 in total ticket revenue.
SELECT c.company_name,
       COUNT(t.ticket_id) AS tickets_sold,
       SUM(t.price) AS total_revenue,
       ROUND(AVG(t.price), 2) AS avg_ticket_price
FROM companies c
JOIN flights f ON c.company_id = f.company_id
JOIN tickets t ON f.flight_id = t.flight_id
GROUP BY c.company_name
HAVING SUM(t.price) > 250
ORDER BY total_revenue DESC;

-- 7. ROLLUP subtotals and grand total
-- Ticket sales breakdown by cabin class and flight status.
SELECT NVL(t.class, 'GRAND TOTAL') AS class,
       NVL(f.flight_status, 'Class Subtotal') AS flight_status,
       COUNT(t.ticket_id) AS ticket_count,
       SUM(t.price) AS total_value
FROM tickets t
JOIN flights f ON t.flight_id = f.flight_id
GROUP BY ROLLUP(t.class, f.flight_status);

-- 8. CUBE multidimensional analysis & GROUPING()
-- Cross-tabulation of ticket revenue and baggage weight across class and flight status.
SELECT DECODE(GROUPING(t.class), 1, 'ALL CLASSES', t.class) AS class,
       DECODE(GROUPING(f.flight_status), 1, 'ALL STATUSES', f.flight_status) AS flight_status,
       COUNT(t.ticket_id) AS ticket_count,
       SUM(t.checked_baggage_kg) AS total_baggage_kg,
       SUM(t.price) AS total_revenue
FROM tickets t
JOIN flights f ON t.flight_id = f.flight_id
GROUP BY CUBE(t.class, f.flight_status);

-- 9. Character string functions (UPPER, INITCAP, SUBSTR, INSTR, LENGTH)
-- Generate boarding reference codes and extract email domains.
SELECT passenger_id,
       UPPER(SUBSTR(last_name, 1, 3)) || '-' || SUBSTR(national_id, 2, 2) AS boarding_code,
       INITCAP(last_name || ' ' || first_name) AS formatted_name,
       LENGTH(last_name || first_name) AS name_length,
       SUBSTR(email, INSTR(email, '@') + 1) AS email_domain
FROM passengers;

-- 10. NULL handling functions (NVL2, COALESCE)
-- Classify traveler status and resolve primary contact method.
SELECT passenger_id,
       last_name || ' ' || first_name AS passenger,
       NVL2(companion_id, 'Accompanied (' || relationship || ')', 'Solo Traveler') AS travel_status,
       COALESCE(phone, email, 'No Contact Info') AS primary_contact
FROM passengers
ORDER BY passenger_id;

-- 11. Numeric functions (ROUND, TRUNC, MOD)
-- Calculate unit cost per kilometer for each issued ticket.
SELECT t.ticket_id,
       r.departure_city || '-' || r.arrival_city AS route,
       t.price,
       r.distance_km,
       ROUND(t.price / r.distance_km, 3) AS price_per_km,
       TRUNC(t.price) AS integer_price,
       MOD(r.distance_km, 100) AS distance_mod_100
FROM tickets t
JOIN flights f ON t.flight_id = f.flight_id
JOIN routes r  ON f.route_id = r.route_id;

-- 12. Date & time functions (EXTRACT, TO_CHAR, LAST_DAY, ADD_MONTHS)
-- Extract flight calendar metadata and fare guarantee expiration dates.
SELECT flight_number,
       departure_date,
       TO_CHAR(departure_date, 'Day') AS day_of_week,
       EXTRACT(MONTH FROM departure_date) AS flight_month,
       LAST_DAY(departure_date) AS month_end,
       ADD_MONTHS(departure_date, 3) AS fare_guarantee_expiry
FROM flights
ORDER BY departure_date;

-- 13. Nested CASE expression
-- Simulate tiered promotional pricing by cabin class, age, and companion status.
SELECT t.ticket_id,
       p.last_name || ' ' || p.first_name AS passenger,
       p.age,
       t.class,
       t.price AS base_price,
       CASE t.class
           WHEN 'Economy' THEN
               CASE
                   WHEN p.age < 18 THEN ROUND(t.price * 0.80, 2)
                   WHEN p.companion_id IS NOT NULL THEN ROUND(t.price * 0.90, 2)
                   ELSE t.price
               END
           WHEN 'Business' THEN
               CASE
                   WHEN p.companion_id IS NOT NULL THEN ROUND(t.price * 0.85, 2)
                   ELSE t.price
               END
           ELSE t.price
       END AS promo_price
FROM tickets t
JOIN passengers p ON t.passenger_id = p.passenger_id
ORDER BY t.ticket_id;

-- 14. DECODE operational status mapping
SELECT flight_number,
       departure_date,
       flight_status,
       DECODE(flight_status,
              'Landed',    'Flight completed successfully',
              'Scheduled', 'Online check-in available',
              'Delayed',   'Schedule updated - check gate monitor',
              'Cancelled', 'Refund eligible',
              'Unknown status') AS operational_notes
FROM flights;

-- 15. Set operator: UNION
-- Calculate tiered loyalty vouchers (5% for single-ticket buyers, 15% for repeat buyers).
SELECT p.passenger_id,
       p.last_name || ' ' || p.first_name AS passenger,
       COUNT(t.ticket_id) AS ticket_count,
       SUM(t.price) AS total_spent,
       ROUND(SUM(t.price) * 0.05, 2) AS loyalty_voucher
FROM passengers p
JOIN tickets t ON p.passenger_id = t.passenger_id
GROUP BY p.passenger_id, p.last_name, p.first_name
HAVING COUNT(t.ticket_id) = 1
UNION
SELECT p.passenger_id,
       p.last_name || ' ' || p.first_name AS passenger,
       COUNT(t.ticket_id) AS ticket_count,
       SUM(t.price) AS total_spent,
       ROUND(SUM(t.price) * 0.15, 2) AS loyalty_voucher
FROM passengers p
JOIN tickets t ON p.passenger_id = t.passenger_id
GROUP BY p.passenger_id, p.last_name, p.first_name
HAVING COUNT(t.ticket_id) >= 2
ORDER BY loyalty_voucher DESC;

-- 16. Set operator: INTERSECT
-- Identify passengers who have booked both Economy and Business class tickets.
SELECT p.passenger_id, p.last_name, p.first_name
FROM passengers p
JOIN tickets t ON p.passenger_id = t.passenger_id
WHERE t.class = 'Economy'
INTERSECT
SELECT p.passenger_id, p.last_name, p.first_name
FROM passengers p
JOIN tickets t ON p.passenger_id = t.passenger_id
WHERE t.class = 'Business';

-- 17. Set operator: MINUS
-- Identify defined routes that currently have no scheduled flights.
SELECT route_id, departure_city, arrival_city FROM routes
MINUS
SELECT r.route_id, r.departure_city, r.arrival_city
FROM routes r
JOIN flights f ON r.route_id = f.route_id;

-- 18. Uncorrelated subquery with ALL operator
-- Premium tickets priced strictly higher than every Economy ticket.
SELECT ticket_id, passenger_id, class, price
FROM tickets
WHERE class <> 'Economy'
  AND price > ALL (SELECT price FROM tickets WHERE class = 'Economy')
ORDER BY price DESC;

-- 19. Correlated subquery in WHERE
-- Tickets priced above the average fare of their respective cabin class.
SELECT t1.ticket_id, t1.class, t1.price
FROM tickets t1
WHERE t1.price > (
    SELECT AVG(t2.price)
    FROM tickets t2
    WHERE t2.class = t1.class
);

-- 20. Relational division with double NOT EXISTS
-- Find airlines operating flights on ALL routes arriving in Paris.
SELECT c.company_id, c.company_name
FROM companies c
WHERE NOT EXISTS (
    SELECT 1
    FROM routes r
    WHERE r.arrival_city = 'Paris'
      AND NOT EXISTS (
          SELECT 1
          FROM flights f
          WHERE f.company_id = c.company_id
            AND f.route_id = r.route_id
      )
);

-- 21. Inline view (subquery in FROM) with ROWNUM
-- Top 3 longest active routes.
SELECT *
FROM (
    SELECT DISTINCT r.departure_city, r.arrival_city, r.distance_km
    FROM routes r
    JOIN flights f ON r.route_id = f.route_id
    ORDER BY r.distance_km DESC
)
WHERE ROWNUM <= 3;

-- 22. Top-Down Hierarchical Query (CONNECT BY + SYS_CONNECT_BY_PATH)
-- Render the complete companion hierarchy tree from root group owners down to leaf dependents.
SELECT passenger_id,
       LPAD(' ', (LEVEL - 1) * 4) || last_name || ' ' || first_name AS companion_tree,
       NVL(relationship, 'Primary Holder') AS group_role,
       LEVEL AS hierarchy_level,
       DECODE(CONNECT_BY_ISLEAF, 1, 'Leaf Dependent', 'Active Companion') AS node_status,
       SYS_CONNECT_BY_PATH(last_name || ' ' || first_name, ' -> ') AS full_chain
FROM passengers
START WITH companion_id IS NULL
CONNECT BY PRIOR passenger_id = companion_id
ORDER SIBLINGS BY last_name;

-- 23. Bottom-Up Hierarchical Query
-- Trace all ascending companions for minor passenger_id = 4 up to the root holder.
SELECT passenger_id,
       last_name || ' ' || first_name AS passenger,
       NVL(relationship, 'Primary Holder') AS role,
       companion_id,
       LEVEL AS ascending_level
FROM passengers
START WITH passenger_id = 4
CONNECT BY passenger_id = PRIOR companion_id
ORDER BY LEVEL;

-- 24. CTE (WITH) + CONNECT_BY_ROOT
-- Consolidate total group members, ticket counts, and total spending per primary holder.
WITH traveler_groups AS (
    SELECT CONNECT_BY_ROOT passenger_id AS root_holder_id,
           CONNECT_BY_ROOT (last_name || ' ' || first_name) AS group_holder,
           passenger_id
    FROM passengers
    START WITH companion_id IS NULL
    CONNECT BY PRIOR passenger_id = companion_id
),
group_expenses AS (
    SELECT tg.root_holder_id,
           tg.group_holder,
           COUNT(DISTINCT tg.passenger_id) AS group_members,
           COUNT(t.ticket_id) AS total_group_tickets,
           NVL(SUM(t.price), 0) AS total_group_spent
    FROM traveler_groups tg
    LEFT JOIN tickets t ON tg.passenger_id = t.passenger_id
    GROUP BY tg.root_holder_id, tg.group_holder
)
SELECT *
FROM group_expenses
ORDER BY total_group_spent DESC;

-- 25. Business Rules Compliance Audit
-- Audit minor/companion same-side-of-aisle seating, booking chronology, and flight eligibility.
SELECT pm.last_name || ' ' || pm.first_name AS minor_passenger,
       pm.age,
       tm.seat_number AS minor_seat,
       pc.last_name || ' ' || pc.first_name AS companion,
       tc.seat_number AS companion_seat,
       f.flight_number,
       f.flight_status,
       CASE
           WHEN SUBSTR(tm.seat_number, 1, 2) = SUBSTR(tc.seat_number, 1, 2)
                AND SUBSTR(tm.seat_number, 3, 1) || SUBSTR(tc.seat_number, 3, 1) IN ('AB', 'BA', 'BC', 'CB', 'DE', 'ED', 'EF', 'FE')
           THEN 'Compliant - Same Aisle Side'
           ELSE 'Non-Compliant - Reallocation Required'
       END AS seating_audit,
       CASE
           WHEN tm.purchase_date <= f.departure_date AND tc.purchase_date <= f.departure_date
           THEN 'Valid Chronology'
           ELSE 'Invalid Purchase Date'
       END AS booking_audit,
       CASE
           WHEN f.flight_status <> 'Cancelled'
           THEN 'Eligible Flight'
           ELSE 'Cancelled Flight'
       END AS flight_audit
FROM passengers pm
JOIN passengers pc ON pm.companion_id = pc.passenger_id
JOIN tickets tm    ON tm.passenger_id = pm.passenger_id
JOIN tickets tc    ON tc.passenger_id = pc.passenger_id AND tm.flight_id = tc.flight_id
JOIN flights f     ON tm.flight_id = f.flight_id
WHERE pm.age < 18
ORDER BY f.flight_number;

-- 26. Aircraft Load Factor Analytics
-- Calculate seat occupancy percentage per flight against declared aircraft capacity.
SELECT f.flight_number,
       c.company_name,
       r.departure_city || ' -> ' || r.arrival_city AS route,
       f.seat_capacity,
       COUNT(t.ticket_id) AS seats_sold,
       f.seat_capacity - COUNT(t.ticket_id) AS available_seats,
       ROUND(COUNT(t.ticket_id) * 100 / f.seat_capacity, 2) AS load_factor_pct
FROM flights f
JOIN companies c ON f.company_id = c.company_id
JOIN routes r    ON f.route_id = r.route_id
LEFT JOIN tickets t ON f.flight_id = t.flight_id
GROUP BY f.flight_number, c.company_name, r.departure_city, r.arrival_city, f.seat_capacity
ORDER BY load_factor_pct DESC, f.flight_number;
