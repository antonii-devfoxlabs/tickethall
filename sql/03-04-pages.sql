-- Lesson 3.4, Your turn: three lists for Tickethall's pages.
\set ON_ERROR_STOP on

-- The genres with at least one event in June 2027.
SELECT genres.name AS genre
FROM genres
WHERE EXISTS (
  SELECT 1
  FROM event_genres
  JOIN events ON events.id = event_genres.event_id
  WHERE event_genres.genre_id = genres.id
    AND events.starts_at >= '2027-06-01'
    AND events.starts_at < '2027-07-01'
)
ORDER BY genres.name;

-- The Porto page: its events and its venues in one list.
SELECT 'event' AS kind, events.name
FROM events
JOIN venues ON venues.id = events.venue_id
WHERE venues.city = 'Porto'
UNION ALL
SELECT 'venue', venues.name
FROM venues
WHERE venues.city = 'Porto'
ORDER BY kind, name;

-- The genres with more events than the average genre.
WITH genre_counts AS (
  SELECT genres.name AS genre,
         COUNT(event_genres.event_id) AS event_count
  FROM genres
  LEFT JOIN event_genres ON event_genres.genre_id = genres.id
  GROUP BY genres.id, genres.name
)
SELECT genre, event_count
FROM genre_counts
WHERE event_count > (SELECT AVG(event_count) FROM genre_counts)
ORDER BY event_count DESC, genre;
