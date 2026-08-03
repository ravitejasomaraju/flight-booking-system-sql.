USE flight_booking_db;

-- 1. Search for available flights from Delhi to New York
SELECT f.flight_number, a.model AS aircraft, f.scheduled_departure, f.base_price
FROM flights f
JOIN aircraft a ON f.aircraft_id = a.aircraft_id
WHERE f.departure_airport = 'DEL' AND f.arrival_airport = 'JFK';

-- 2. Check remaining seats on a specific flight (AI-101)
SELECT f.flight_number, a.total_capacity - COUNT(t.ticket_id) AS seats_remaining
FROM flights f
JOIN aircraft a ON f.aircraft_id = a.aircraft_id
LEFT JOIN tickets t ON f.flight_id = t.flight_id
WHERE f.flight_number = 'AI-101'
GROUP BY f.flight_number, a.total_capacity;

-- 3. Get full ticket itinerary for a specific booking (PNR8899)
SELECT b.booking_reference, CONCAT(p.first_name, ' ', p.last_name) AS passenger, f.flight_number, f.departure_airport, f.arrival_airport, t.seat_number
FROM bookings b
JOIN passengers p ON b.passenger_id = p.passenger_id
JOIN tickets t ON b.booking_id = t.booking_id
JOIN flights f ON t.flight_id = f.flight_id
WHERE b.booking_reference = 'PNR8899';
