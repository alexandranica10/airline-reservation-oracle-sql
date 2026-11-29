-- ============================================================================
-- 02_seed_data.sql
-- Initial Dataset Population (Companies, Routes, Passengers, Flights, Tickets)
-- ============================================================================

-- 1. Airlines (15 records)
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (101, 'Tarom',             'Romania',        '0212002020', 'contact@tarom.com');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (102, 'Wizz Air',          'Hungary',        '0213003030', 'info@wizzair.com');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (103, 'Ryanair',           'Ireland',        '0214004040', 'suport@ryanair.com');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (104, 'Lufthansa',         'Germany',        '0215005050', 'contact@lufthansa.de');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (105, 'Air France',        'France',         '0216006060', 'help@airfrance.fr');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (106, 'KLM',               'Netherlands',    '0217007070', 'info@klm.nl');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (107, 'British Airways',   'United Kingdom', '0218008080', 'contact@ba.com');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (108, 'Turkish Airlines',  'Turkey',         '0219009090', 'info@thy.com');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (109, 'Qatar Airways',     'Qatar',          '0211011010', 'support@qatar.qa');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (110, 'Emirates',          'UAE',            '0212022020', 'contact@emirates.ae');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (111, 'Austrian Airlines', 'Austria',        '0213033030', 'info@austrian.com');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (112, 'LOT',               'Poland',         '0214044040', 'contact@lot.pl');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (113, 'Swiss',             'Switzerland',    '0215055050', 'info@swiss.ch');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (114, 'Air Serbia',        'Serbia',         '0216066060', 'contact@airserbia.com');
INSERT INTO companies (company_id, company_name, country, phone, email) VALUES (115, 'Aegean',            'Greece',         '0217077070', 'help@aegean.gr');

-- 2. Flight routes (15 records)
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (201, 'Bucuresti',   'Paris',     1870);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (202, 'Bucuresti',   'Londra',    2090);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (203, 'Cluj-Napoca', 'Roma',      1200);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (204, 'Timisoara',   'Milano',     950);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (205, 'Iasi',        'Viena',      980);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (206, 'Bucuresti',   'Istanbul',   420);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (207, 'Cluj-Napoca', 'Munchen',    930);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (208, 'Bucharest',   'Dubai',     3400);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (209, 'Bucharest',   'Doha',      3100);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (210, 'Sibiu',       'Frankfurt', 1150);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (211, 'Bucharest',   'Amsterdam', 1780);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (212, 'Bucharest',   'Madrid',    2470);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (213, 'Craiova',     'Bruxelles', 1700);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (214, 'Bucharest',   'Atena',      750);
INSERT INTO routes (route_id, departure_city, arrival_city, distance_km) VALUES (215, 'Iasi',        'Barcelona', 2250);

-- 3. Passengers (15 records forming a 3-level companion hierarchy)
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (1,  'Popescu',   'Ion',       'ion.popescu@email.com',        '0786352637', '1900101123456', 36, NULL, NULL);
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (2,  'Ionescu',   'Niculaie',  'ionescu.niculaie@email.com',   '0722111222', '1740515175362', 52, NULL, NULL);
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (3,  'Popescu',   'Elena',     'elena.popescu@email.com',      '0721001101', '2910512123456', 35, 1,    'Spouse');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (4,  'Popescu',   'Alexandra', 'alexandra.popescu@email.com',  '0789122344', '6140718536351', 12, 3,    'Daughter');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (5,  'Popescu',   'Andrei',    'andrei.popescu@email.com',     NULL,         '5160815123456', 10, 1,    'Son');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (6,  'Ionescu',   'Georgeta',  'georgeta.ionescu@email.com',   '0778765644', '2760320652617', 50, 2,    'Spouse');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (7,  'Nica',      'Maria',     'nica.maria@email.com',         '0711290390', '2900914654312', 36, 6,    'Relative');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (8,  'Tudor',     'Mircea',    'mircea.tudor@email.com',       '0721001103', '1850410657463', 41, NULL, NULL);
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (9,  'Tudor',     'Andreea',   'andreea.tudor@email.com',      NULL,         '6130726354682', 13, 8,    'Daughter');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (10, 'Frincu',    'Daniela',   'daniela.frincu@email.com',     '0721001104', '2880912621384', 38, NULL, NULL);
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (11, 'Frincu',    'Catalin',   'catalin.frincu@email.com',     '0782716345', '5150419543456', 11, 10,   'Guardian');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (12, 'Panait',    'Cristina',  'cristina.panait@email.com',    '0721001105', '2840311678909', 42, NULL, NULL);
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (13, 'Panait',    'Mihaela',   'mihaela.panait@email.com',     NULL,         '6170922876765', 9,  12,   'Daughter');
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (14, 'Novaceanu', 'Dan',       'dan.novaceanu@email.com',      '0721001110', '1750425323456', 51, NULL, NULL);
INSERT INTO passengers (passenger_id, last_name, first_name, email, phone, national_id, age, companion_id, relationship) VALUES (15, 'Novaceanu', 'Cornelia',  'novaceanu.cornelia@email.com', '0798466787', '2450418323456', 81, 14,   'Medical Escort');

-- 4. Flights (15 records)
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (301, 'RO381',  TO_DATE('2026-11-01', 'YYYY-MM-DD'), '08:00', TO_DATE('2026-11-01', 'YYYY-MM-DD'), '10:30', 101, 201, 150, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (302, 'W63001', TO_DATE('2026-11-02', 'YYYY-MM-DD'), '06:15', TO_DATE('2026-11-02', 'YYYY-MM-DD'), '07:45', 102, 202, 230, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (303, 'FR402',  TO_DATE('2026-11-03', 'YYYY-MM-DD'), '09:00', TO_DATE('2026-11-03', 'YYYY-MM-DD'), '10:15', 103, 203, 189, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (304, 'LH505',  TO_DATE('2026-11-04', 'YYYY-MM-DD'), '11:30', TO_DATE('2026-11-04', 'YYYY-MM-DD'), '12:45', 104, 210, 180, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (305, 'AF108',  TO_DATE('2026-11-05', 'YYYY-MM-DD'), '14:00', TO_DATE('2026-11-05', 'YYYY-MM-DD'), '16:30', 105, 201, 200, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (306, 'KL890',  TO_DATE('2026-11-06', 'YYYY-MM-DD'), '07:20', TO_DATE('2026-11-06', 'YYYY-MM-DD'), '09:30', 106, 211, 175, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (307, 'BA202',  TO_DATE('2026-11-07', 'YYYY-MM-DD'), '18:45', TO_DATE('2026-11-07', 'YYYY-MM-DD'), '20:15', 107, 202, 210, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (308, 'TK104',  TO_DATE('2026-11-08', 'YYYY-MM-DD'), '21:00', TO_DATE('2026-11-08', 'YYYY-MM-DD'), '22:30', 108, 206, 190, 'Landed');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (309, 'QR411',  TO_DATE('2026-11-22', 'YYYY-MM-DD'), '15:10', TO_DATE('2026-11-22', 'YYYY-MM-DD'), '20:40', 109, 209, 280, 'Scheduled');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (310, 'EK221',  TO_DATE('2026-11-23', 'YYYY-MM-DD'), '13:00', TO_DATE('2026-11-23', 'YYYY-MM-DD'), '19:15', 110, 208, 350, 'Scheduled');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (311, 'OS311',  TO_DATE('2026-11-24', 'YYYY-MM-DD'), '06:00', TO_DATE('2026-11-24', 'YYYY-MM-DD'), '06:50', 111, 205, 120, 'Scheduled');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (312, 'RO404',  TO_DATE('2026-11-25', 'YYYY-MM-DD'), '08:30', TO_DATE('2026-11-25', 'YYYY-MM-DD'), '11:45', 101, 212, 160, 'Scheduled');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (313, 'W6400',  TO_DATE('2026-11-26', 'YYYY-MM-DD'), '19:30', TO_DATE('2026-11-26', 'YYYY-MM-DD'), '21:10', 102, 213, 230, 'Cancelled');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (314, 'A3602',  TO_DATE('2026-11-27', 'YYYY-MM-DD'), '10:00', TO_DATE('2026-11-27', 'YYYY-MM-DD'), '11:30', 115, 214, 170, 'Scheduled');
INSERT INTO flights (flight_id, flight_number, departure_date, departure_time, arrival_date, arrival_time, company_id, route_id, seat_capacity, flight_status) VALUES (315, 'W6500',  TO_DATE('2026-11-28', 'YYYY-MM-DD'), '16:00', TO_DATE('2026-11-28', 'YYYY-MM-DD'), '18:45', 102, 215, 230, 'Scheduled');

-- 5. Tickets (18 records; minors assigned adjacent same-side-of-aisle seats with companions)
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (401, 3,  301, '12A', TO_DATE('2026-10-15', 'YYYY-MM-DD'), 150.50, 'Economy',  20);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (402, 4,  301, '12B', TO_DATE('2026-10-15', 'YYYY-MM-DD'), 150.50, 'Economy',  10);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (403, 2,  302, '14C', TO_DATE('2026-10-16', 'YYYY-MM-DD'),  45.00, 'Economy',   0);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (404, 6,  302, '14D', TO_DATE('2026-10-16', 'YYYY-MM-DD'),  45.00, 'Economy',  10);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (405, 1,  303, '02A', TO_DATE('2026-10-17', 'YYYY-MM-DD'), 125.00, 'Economy',  20);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (406, 5,  303, '02B', TO_DATE('2026-10-17', 'YYYY-MM-DD'), 125.00, 'Economy',  10);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (407, 3,  304, '21F', TO_DATE('2026-10-18', 'YYYY-MM-DD'), 310.00, 'Business', 25);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (408, 6,  305, '11A', TO_DATE('2026-10-19', 'YYYY-MM-DD'), 340.50, 'Business', 25);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (409, 7,  306, '09D', TO_DATE('2026-10-20', 'YYYY-MM-DD'), 190.00, 'Economy',  20);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (410, 8,  307, '05E', TO_DATE('2026-10-21', 'YYYY-MM-DD'), 280.75, 'Business', 20);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (411, 9,  307, '05F', TO_DATE('2026-10-21', 'YYYY-MM-DD'), 280.75, 'Business', 20);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (412, 14, 308, '18E', TO_DATE('2026-10-22', 'YYYY-MM-DD'), 160.00, 'Economy',  15);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (413, 15, 309, '22A', TO_DATE('2026-10-23', 'YYYY-MM-DD'), 450.00, 'Business', 30);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (414, 1,  310, '02A', TO_DATE('2026-10-24', 'YYYY-MM-DD'), 950.00, 'First',    32);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (415, 10, 311, '04A', TO_DATE('2026-10-25', 'YYYY-MM-DD'), 115.00, 'Economy',  20);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (416, 11, 311, '04B', TO_DATE('2026-10-25', 'YYYY-MM-DD'), 115.00, 'Economy',  10);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (417, 12, 313, '07A', TO_DATE('2026-10-27', 'YYYY-MM-DD'),  65.00, 'Economy',  10);
INSERT INTO tickets (ticket_id, passenger_id, flight_id, seat_number, purchase_date, price, class, checked_baggage_kg) VALUES (418, 13, 313, '07B', TO_DATE('2026-10-27', 'YYYY-MM-DD'),  65.00, 'Economy',   0);

COMMIT;
