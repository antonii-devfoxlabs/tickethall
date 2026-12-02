-- Lesson 2.6, project step: what Tickethall shows today.
\set ON_ERROR_STOP on

-- Events with tickets on sale, the soonest first.
SELECT name, starts_at, price
FROM events
WHERE on_sale
ORDER BY starts_at;

-- Venues by city.
SELECT name, city, capacity
FROM venues
ORDER BY city, name;
