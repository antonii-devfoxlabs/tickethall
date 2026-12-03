-- expect: cannot insert a non-DEFAULT value into column "id"
-- Lesson 5.5: after the first migration, only PostgreSQL picks an id.
INSERT INTO orders (id, buyer_email, status, total)
VALUES (7, 'gus@example.com', 'paid', 18.50);
