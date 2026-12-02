-- Lesson 3.5, project step: seats sold in more than one paid order.
\set ON_ERROR_STOP on

SELECT order_items.seat_id, COUNT(*) AS paid_orders
FROM order_items
JOIN orders ON orders.id = order_items.order_id
WHERE orders.status = 'paid'
GROUP BY order_items.seat_id
HAVING COUNT(*) > 1
ORDER BY order_items.seat_id;
