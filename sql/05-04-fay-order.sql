-- Lesson 5.4, Your turn: Fay's order for seat A-14, in a transaction.
\set ON_ERROR_STOP on

BEGIN;
INSERT INTO orders (id, buyer_email, status, total)
VALUES (6, 'fay@example.com', 'paid', 35.00);
INSERT INTO order_items (order_id, seat_id, price)
VALUES (6, 4, 35.00);
COMMIT;
