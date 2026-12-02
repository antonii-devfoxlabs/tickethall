-- Lesson 3.5, project step: tickets sold per event.
\set ON_ERROR_STOP on

WITH paid_items AS (
  SELECT seats.event_id, order_items.price
  FROM order_items
  JOIN orders ON orders.id = order_items.order_id
  JOIN seats ON seats.id = order_items.seat_id
  WHERE orders.status = 'paid'
)
SELECT events.name AS event,
       COUNT(paid_items.event_id) AS tickets_sold,
       COALESCE(SUM(paid_items.price), 0.00) AS revenue
FROM events
LEFT JOIN paid_items ON paid_items.event_id = events.id
GROUP BY events.id, events.name
ORDER BY tickets_sold DESC, events.name;
