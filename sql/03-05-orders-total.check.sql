-- Lesson 3.5, project step: orders whose total is not their tickets'.
\set ON_ERROR_STOP on

WITH item_totals AS (
  SELECT order_id, SUM(price) AS items_total
  FROM order_items
  GROUP BY order_id
)
SELECT orders.id, orders.total, item_totals.items_total
FROM orders
LEFT JOIN item_totals ON item_totals.order_id = orders.id
WHERE orders.total <> COALESCE(item_totals.items_total, 0.00)
ORDER BY orders.id;
