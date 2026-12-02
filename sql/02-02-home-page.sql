-- Lesson 2.2, Your turn: two boxes on Tickethall's home page.
\set ON_ERROR_STOP on

-- Cheap tickets: under 20.00, the cheapest first, ties by name.
SELECT name, price
FROM events
WHERE price < 20.00
ORDER BY price, name;

-- Last chance: the two events on sale that start last.
SELECT name, starts_at
FROM events
WHERE on_sale
ORDER BY starts_at DESC
LIMIT 2;
