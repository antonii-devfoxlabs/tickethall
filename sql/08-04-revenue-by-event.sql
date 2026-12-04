-- Lesson 8.4: money per event from paid orders. The lesson's example
-- AI answer summed orders.total, which the join repeats on every
-- ticket of an order. Checked: the events add up to the paid total.
SELECT events.name AS event, SUM(order_items.price) AS revenue
FROM orders
JOIN order_items ON order_items.order_id = orders.id
JOIN seats ON seats.id = order_items.seat_id
JOIN events ON events.id = seats.event_id
WHERE orders.status = 'paid'
GROUP BY events.name
ORDER BY revenue DESC;
