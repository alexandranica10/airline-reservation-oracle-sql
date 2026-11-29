-- ============================================================================
-- 03_transactions_and_admin.sql
-- Operational Updates, Transaction Control, MERGE Upserts & Oracle Maintenance
-- ============================================================================

-- 1. Update passenger contact number
UPDATE passengers
SET phone = '0734355679'
WHERE passenger_id = 1;

-- 2. Apply a +50 fare surcharge on flight 301
UPDATE tickets
SET price = price + 50
WHERE flight_id = 301;

-- 3. Grant a 10% group discount to accompanied travelers (UPDATE with subquery)
UPDATE tickets
SET price = ROUND(price * 0.90, 2)
WHERE passenger_id IN (
    SELECT passenger_id
    FROM passengers
    WHERE companion_id IS NOT NULL
);

-- 4. Update route 210 destination to Berlin and standardize Tarom branding
UPDATE routes
SET arrival_city = 'Berlin', distance_km = 1350
WHERE route_id = 210;

UPDATE companies
SET company_name = 'TAROM'
WHERE company_id = 101;

-- 5. Multi-column update for delayed flight 312
UPDATE flights
SET (departure_time, arrival_time, flight_status) = (
    SELECT '09:30', '12:45', 'Delayed' FROM dual
)
WHERE flight_id = 312;

-- 6. Schedule a recurring weekly flight 7 days after flight 301 (INSERT via subquery)
INSERT INTO flights (
    flight_id, flight_number, departure_date, departure_time,
    arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status
)
SELECT 316, flight_number, departure_date + 7, departure_time,
       arrival_date + 7, arrival_time, company_id, route_id, seat_capacity, 'Scheduled'
FROM flights
WHERE flight_id = 301;

-- 7. Transaction control demonstration (SAVEPOINT & ROLLBACK TO)
SAVEPOINT sp_before_delete;

DELETE FROM tickets WHERE flight_id = 310;
SELECT COUNT(*) AS temp_remaining_tickets FROM tickets;

ROLLBACK TO SAVEPOINT sp_before_delete;

-- 8. Purge tickets linked to cancelled flights
DELETE FROM tickets
WHERE flight_id IN (
    SELECT flight_id
    FROM flights
    WHERE flight_status = 'Cancelled'
);

-- 9. Synchronize fare adjustments and insert new bookings via MERGE
CREATE TABLE fare_adjustments (
    ticket_id          NUMBER(6),
    passenger_id       NUMBER(6),
    flight_id          NUMBER(6),
    seat_number        VARCHAR2(3),
    purchase_date      DATE,
    new_price          NUMBER(8,2),
    class              VARCHAR2(15),
    checked_baggage_kg NUMBER(2)
);

INSERT INTO fare_adjustments VALUES (403, 2, 302, '14C', TO_DATE('2026-10-16', 'YYYY-MM-DD'),  55.00, 'Economy', 10);
INSERT INTO fare_adjustments VALUES (419, 6, 311, '08C', TO_DATE('2026-11-10', 'YYYY-MM-DD'), 130.00, 'Economy', 20);

MERGE INTO tickets t
USING fare_adjustments fa
ON (t.ticket_id = fa.ticket_id)
WHEN MATCHED THEN
    UPDATE SET t.price = fa.new_price,
               t.checked_baggage_kg = fa.checked_baggage_kg
WHEN NOT MATCHED THEN
    INSERT (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg)
    VALUES (fa.ticket_id, fa.passenger_id, fa.flight_id, fa.seat_number, fa.purchase_date, fa.new_price, fa.class, fa.checked_baggage_kg);

DROP TABLE fare_adjustments PURGE;

COMMIT;

-- 10. Oracle Flashback Table recovery demonstration
CREATE TABLE passengers_backup AS SELECT * FROM passengers;
DROP TABLE passengers_backup;
FLASHBACK TABLE passengers_backup TO BEFORE DROP;
SELECT COUNT(*) AS recovered_records FROM passengers_backup;
DROP TABLE passengers_backup PURGE;

-- 11. Data dictionary metadata inspection
SELECT c.table_name,
       c.constraint_name,
       c.constraint_type,
       col.column_name,
       col.position,
       c.status
FROM user_constraints c
JOIN user_cons_columns col ON c.constraint_name = col.constraint_name
WHERE c.table_name IN ('COMPANIES', 'ROUTES', 'PASSENGERS', 'FLIGHTS', 'TICKETS')
ORDER BY c.table_name, c.constraint_type, c.constraint_name, col.position;
