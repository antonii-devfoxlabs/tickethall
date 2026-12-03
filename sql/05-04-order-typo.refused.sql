-- expect: violates foreign key constraint "order_items_seat_id_fkey"
-- Lesson 5.4: Eli's order with a mistyped seat, in one transaction.
-- The third INSERT fails, psql stops, and nothing is kept.
BEGIN;
INSERT INTO orders (id, buyer_email, status, total)
VALUES (5, 'eli@example.com', 'paid', 37.00);
INSERT INTO order_items (order_id, seat_id, price)
VALUES (5, 6, 18.50);
INSERT INTO order_items (order_id, seat_id, price)
VALUES (5, 70, 18.50);
COMMIT;
