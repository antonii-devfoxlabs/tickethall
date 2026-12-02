-- Lesson 2.2, Your turn: two boxes on Tickethall's home page.
\set ON_ERROR_STOP on

-- Cheap tickets: on sale, under 25.00, the cheapest first.
SELECT name, price
FROM events
WHERE on_sale AND price < 25.00
ORDER BY price;

-- Last chance: the two events on sale that start last.
SELECT name, starts_at
FROM events
WHERE on_sale
ORDER BY starts_at DESC
LIMIT 2;
