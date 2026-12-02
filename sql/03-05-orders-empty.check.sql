-- Lesson 3.5, project step: paid orders with no tickets in them.
\set ON_ERROR_STOP on

SELECT orders.id, orders.buyer_email, orders.total
FROM orders
WHERE orders.status = 'paid'
  AND NOT EXISTS (
    SELECT 1
    FROM order_items
    WHERE order_items.order_id = orders.id
  )
ORDER BY orders.id;
