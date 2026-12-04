-- Lesson 8.3: every ticket of a paid order, with its venue. Count
-- these rows by hand to check the per-venue numbers another way.
SELECT venues.name AS venue, orders.id AS order_id,
       seats.label AS seat, order_items.price
FROM order_items
JOIN orders ON orders.id = order_items.order_id
JOIN seats ON seats.id = order_items.seat_id
JOIN events ON events.id = seats.event_id
JOIN venues ON venues.id = events.venue_id
WHERE orders.status = 'paid'
ORDER BY venue, order_id, seat;
