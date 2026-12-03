-- Lesson 6.2, project step: the events in one city on one day, as
-- the site's search asks for them.
\set ON_ERROR_STOP on

SELECT events.name, events.starts_at, venues.name AS venue
FROM events
JOIN venues ON venues.id = events.venue_id
WHERE venues.city = 'Lisbon'
  AND events.starts_at >= '2027-06-02 00:00 Europe/Lisbon'
  AND events.starts_at < '2027-06-03 00:00 Europe/Lisbon'
ORDER BY events.starts_at;
