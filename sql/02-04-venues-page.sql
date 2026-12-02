-- Lesson 2.4, Your turn: two queries for the venues page.
\set ON_ERROR_STOP on

-- Venues to check: the capacity is not known yet.
SELECT id, name, city
FROM venues
WHERE capacity IS NULL;

-- Venue list: the largest first, an unknown capacity last.
SELECT name,
  COALESCE(city || ' - ' || capacity || ' seats',
    city || ' - capacity not known') AS details
FROM venues
ORDER BY capacity DESC NULLS LAST;
