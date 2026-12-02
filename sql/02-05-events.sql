-- Lesson 2.5: the Poetry Slam gets its price and goes on sale.
\set ON_ERROR_STOP on

UPDATE events
SET price = 12.00, on_sale = true
WHERE id = 9;
