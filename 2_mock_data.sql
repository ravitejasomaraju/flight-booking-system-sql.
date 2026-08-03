USE flight_booking_db;

INSERT INTO airports (airport_code, airport_name, city, country) VALUES
('DEL', 'Indira Gandhi International Airport', 'New Delhi', 'India'),
('BOM', 'Chhatrapati Shivaji Maharaj International', 'Mumbai', 'India'),
('JFK', 'John F. Kennedy International Airport', 'New York', 'USA');

INSERT INTO aircraft (model, total_capacity) VALUES
('Boeing 777-300ER', 350),
('Airbus A320neo', 180);

INSERT INTO flights (flight_number, aircraft_id, departure_airport, arrival_airport, scheduled_departure, scheduled_arrival, base_price) VALUES
('AI-101', 1, 'DEL', 'JFK', '2026-09-15 02:00:00', '2026-09-15 07:30:00', 850.00),
('6E-202', 2, 'DEL', 'BOM', '2026-09-10 14:00:00', '2026-09-10 16:15:00', 120.00);

INSERT INTO passengers (first_name, last_name, email, phone, passport_number) VALUES
('Rahul', 'Sharma', 'rahul.s@example.com', '+91-9876543210', 'Z1234567');

INSERT INTO bookings (booking_reference, passenger_id, total_amount, booking_status) VALUES
('PNR8899', 1, 950.00, 'Confirmed');

INSERT INTO tickets (booking_id, flight_id, seat_number, class, fare_price) VALUES
(1, 1, '12A', 'Economy', 850.00);
