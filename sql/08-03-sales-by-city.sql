-- Lesson 8.3, Your turn: tickets sold and revenue per city, paid
-- orders only. Checked: the cities add up to the paid orders' total.
WITH paid_items AS (
  SELECT order_items.seat_id, order_items.price
  FROM order_items
  JOIN orders ON orders.id = order_items.order_id
  WHERE orders.status = 'paid'
)
SELECT venues.city,
       COUNT(paid_items.seat_id) AS tickets,
       COALESCE(SUM(paid_items.price), 0.00) AS revenue
FROM venues
LEFT JOIN events ON events.venue_id = venues.id
LEFT JOIN seats ON seats.event_id = events.id
LEFT JOIN paid_items ON paid_items.seat_id = seats.id
GROUP BY venues.city
ORDER BY revenue DESC, venues.city;
