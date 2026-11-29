-- ============================================================================
-- 01_schema.sql
-- Airline Reservation & Flight Operations System - DDL Schema Definition
-- Dialect: Oracle SQL
-- ============================================================================

-- Initial cleanup (safe re-run)
DROP TABLE tickets CASCADE CONSTRAINTS PURGE;
DROP TABLE flights CASCADE CONSTRAINTS PURGE;
DROP TABLE passengers CASCADE CONSTRAINTS PURGE;
DROP TABLE routes CASCADE CONSTRAINTS PURGE;
DROP TABLE companies CASCADE CONSTRAINTS PURGE;

-- 1. Airlines table
CREATE TABLE companies (
    company_id   NUMBER(6)    CONSTRAINT pk_companies PRIMARY KEY,
    company_name VARCHAR2(30) CONSTRAINT nn_comp_name NOT NULL,
    country      VARCHAR2(20) CONSTRAINT nn_comp_country NOT NULL,
    phone        VARCHAR2(15),
    email        VARCHAR2(40) CONSTRAINT nn_comp_email NOT NULL
                              CONSTRAINT uq_comp_email UNIQUE
                              CONSTRAINT ck_comp_email_fmt CHECK (email LIKE '%@%.%')
);

-- 2. Flight routes table
CREATE TABLE routes (
    route_id       NUMBER(6)    CONSTRAINT pk_routes PRIMARY KEY,
    departure_city VARCHAR2(30) CONSTRAINT nn_routes_dep NOT NULL,
    arrival_city   VARCHAR2(30) CONSTRAINT nn_routes_arr NOT NULL,
    distance_km    NUMBER(5)    CONSTRAINT ck_routes_dist CHECK (distance_km > 0),
    CONSTRAINT ck_routes_cities CHECK (UPPER(departure_city) <> UPPER(arrival_city)),
    CONSTRAINT uq_route_cities UNIQUE (departure_city, arrival_city)
);

-- 3. Passengers table (with self-referencing companion hierarchy)
CREATE TABLE passengers (
    passenger_id NUMBER(6)    CONSTRAINT pk_passengers PRIMARY KEY,
    last_name    VARCHAR2(40) CONSTRAINT nn_pass_last_name NOT NULL,
    first_name   VARCHAR2(30) CONSTRAINT nn_pass_first_name NOT NULL,
    email        VARCHAR2(40) CONSTRAINT nn_pass_email NOT NULL
                              CONSTRAINT uq_pass_email UNIQUE
                              CONSTRAINT ck_pass_email_fmt CHECK (email LIKE '%@%.%'),
    phone        VARCHAR2(15),
    national_id  CHAR(13)     CONSTRAINT nn_pass_nid NOT NULL
                              CONSTRAINT uq_pass_nid UNIQUE
                              CONSTRAINT ck_pass_nid_len CHECK (LENGTH(TRIM(national_id)) = 13),
    age          NUMBER(3)    CONSTRAINT nn_pass_age NOT NULL
                              CONSTRAINT ck_pass_age CHECK (age BETWEEN 0 AND 120),
    companion_id NUMBER(6)    CONSTRAINT fk_pass_companion REFERENCES passengers(passenger_id),
    relationship VARCHAR2(20),
    CONSTRAINT ck_pass_no_self CHECK (companion_id <> passenger_id),
    CONSTRAINT ck_pass_companion CHECK (
        (companion_id IS NULL AND relationship IS NULL) OR
        (companion_id IS NOT NULL AND relationship IS NOT NULL)
    ),
    CONSTRAINT ck_pass_minor_comp CHECK (
        age >= 18 OR (age < 18 AND companion_id IS NOT NULL)
    ),
    CONSTRAINT ck_pass_rel_age CHECK (
        relationship NOT IN ('Spouse') OR age >= 18
    )
);

-- 4. Flights table
CREATE TABLE flights (
    flight_id      NUMBER(6)    CONSTRAINT pk_flights PRIMARY KEY,
    flight_number  VARCHAR2(10) CONSTRAINT nn_flt_num NOT NULL,
    departure_date DATE         CONSTRAINT nn_flt_dep_date NOT NULL,
    departure_time CHAR(5)      CONSTRAINT nn_flt_dep_time NOT NULL
                                CONSTRAINT ck_flt_dep_time_fmt CHECK (departure_time LIKE '__:__'),
    arrival_date   DATE         CONSTRAINT nn_flt_arr_date NOT NULL,
    arrival_time   CHAR(5)      CONSTRAINT nn_flt_arr_time NOT NULL
                                CONSTRAINT ck_flt_arr_time_fmt CHECK (arrival_time LIKE '__:__'),
    company_id     NUMBER(6)    CONSTRAINT nn_flt_comp_id NOT NULL
                                CONSTRAINT fk_flt_company REFERENCES companies(company_id),
    route_id       NUMBER(6)    CONSTRAINT nn_flt_route_id NOT NULL
                                CONSTRAINT fk_flt_route REFERENCES routes(route_id),
    seat_capacity  NUMBER(3)    DEFAULT 180 CONSTRAINT nn_flt_cap NOT NULL
                                CONSTRAINT ck_flt_cap CHECK (seat_capacity BETWEEN 50 AND 400),
    flight_status  VARCHAR2(15) DEFAULT 'Scheduled' CONSTRAINT nn_flt_status NOT NULL
                                CONSTRAINT ck_flt_status CHECK (
                                    flight_status IN ('Scheduled', 'Boarding', 'Departed', 'Landed', 'Cancelled', 'Delayed')
                                ),
    CONSTRAINT ck_flt_date_time CHECK (
        arrival_date > departure_date OR
        (arrival_date = departure_date AND arrival_time > departure_time)
    ),
    CONSTRAINT uq_flt_num_date UNIQUE (flight_number, departure_date)
);

-- 5. Tickets table
CREATE TABLE tickets (
    ticket_id          NUMBER(6)    CONSTRAINT pk_tickets PRIMARY KEY,
    passenger_id       NUMBER(6)    CONSTRAINT nn_tkt_pass_id NOT NULL
                                    CONSTRAINT fk_tkt_passenger REFERENCES passengers(passenger_id),
    flight_id          NUMBER(6)    CONSTRAINT nn_tkt_flt_id NOT NULL
                                    CONSTRAINT fk_tkt_flight REFERENCES flights(flight_id),
    seat_number        VARCHAR2(3)  CONSTRAINT nn_tkt_seat NOT NULL,
    purchase_date      DATE         DEFAULT SYSDATE CONSTRAINT nn_tkt_purch_date NOT NULL,
    price              NUMBER(8,2)  CONSTRAINT nn_tkt_price NOT NULL
                                    CONSTRAINT ck_tkt_price CHECK (price > 0),
    class              VARCHAR2(15) DEFAULT 'Economy' CONSTRAINT nn_tkt_class NOT NULL
                                    CONSTRAINT ck_tkt_class CHECK (class IN ('Economy', 'Business', 'First')),
    checked_baggage_kg NUMBER(2)    DEFAULT 0 CONSTRAINT nn_tkt_baggage NOT NULL
                                    CONSTRAINT ck_tkt_baggage_lim CHECK (checked_baggage_kg BETWEEN 0 AND 32),
    CONSTRAINT uq_tkt_flight_seat UNIQUE (flight_id, seat_number),
    CONSTRAINT uq_tkt_pass_flight UNIQUE (passenger_id, flight_id),
    CONSTRAINT ck_tkt_seat_fmt CHECK (
        LENGTH(seat_number) = 3
        AND SUBSTR(seat_number, 1, 2) BETWEEN '01' AND '45'
        AND SUBSTR(seat_number, 3, 1) IN ('A', 'B', 'C', 'D', 'E', 'F')
    ),
    CONSTRAINT ck_tkt_class_price CHECK (
        (class = 'Economy'  AND price >= 30)  OR
        (class = 'Business' AND price >= 200) OR
        (class = 'First'    AND price >= 400)
    ),
    CONSTRAINT ck_tkt_class_baggage CHECK (
        class = 'Economy' OR checked_baggage_kg >= 20
    )
);
