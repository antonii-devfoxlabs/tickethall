-- Lesson 8.3: tickets sold and revenue per venue, paid orders only.
-- Written with an AI tool's help; read and checked before it ran.
WITH paid_items AS (
  SELECT order_items.seat_id, order_items.price
  FROM order_items
  JOIN orders ON orders.id = order_items.order_id
  WHERE orders.status = 'paid'
)
SELECT venues.name AS venue,
       COUNT(paid_items.seat_id) AS tickets,
       COALESCE(SUM(paid_items.price), 0.00) AS revenue
FROM venues
LEFT JOIN events ON events.venue_id = venues.id
LEFT JOIN seats ON seats.event_id = events.id
LEFT JOIN paid_items ON paid_items.seat_id = seats.id
GROUP BY venues.id, venues.name
ORDER BY revenue DESC, venue;
