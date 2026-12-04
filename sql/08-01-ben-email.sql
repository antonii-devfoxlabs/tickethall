-- Lesson 8.1, Your turn: Ben asked for a new email on his order.
-- Run it inside BEGIN READ WRITE, and COMMIT only after UPDATE 1.
UPDATE orders SET buyer_email = 'ben.ward@example.com'
WHERE id = 2
RETURNING id, buyer_email;
