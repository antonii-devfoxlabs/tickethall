-- Lesson 5.4: Eli's order and its two tickets, all or nothing.
\set ON_ERROR_STOP on

BEGIN;
INSERT INTO orders (id, buyer_email, status, total)
VALUES (5, 'eli@example.com', 'paid', 37.00);
INSERT INTO order_items (order_id, seat_id, price)
VALUES (5, 6, 18.50);
INSERT INTO order_items (order_id, seat_id, price)
VALUES (5, 7, 18.50);
COMMIT;
