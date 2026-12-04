-- Lesson 8.4: the Lumen Quartet's tickets, for the venue to check
-- its sales. Only the columns it asked for: no buyer's email.
SELECT orders.id AS order_id, orders.status,
       seats.label AS seat, order_items.price
FROM orders
JOIN order_items ON order_items.order_id = orders.id
JOIN seats ON seats.id = order_items.seat_id
WHERE seats.event_id = 1
ORDER BY order_id, seat;
