-- Lesson 3.2, Your turn: the genres page.
\set ON_ERROR_STOP on

-- Every genre with its events; a genre with none shows NULL.
SELECT genres.name AS genre, events.name AS event
FROM genres
LEFT JOIN event_genres ON event_genres.genre_id = genres.id
LEFT JOIN events ON events.id = event_genres.event_id
ORDER BY genres.name, events.name;

-- The genres that no event has.
SELECT genres.name
FROM genres
LEFT JOIN event_genres ON event_genres.genre_id = genres.id
WHERE event_genres.genre_id IS NULL;
