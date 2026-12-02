-- Lesson 3.3, Your turn: the genres report.
\set ON_ERROR_STOP on

-- Every genre with the number of its events; Folk has 0.
SELECT genres.name AS genre, COUNT(event_genres.event_id) AS event_count
FROM genres
LEFT JOIN event_genres ON event_genres.genre_id = genres.id
GROUP BY genres.id, genres.name
ORDER BY event_count DESC, genres.name;

-- The genres with two or more events, and their cheapest ticket.
SELECT genres.name AS genre, COUNT(events.id) AS event_count,
       MIN(events.price) AS cheapest
FROM genres
JOIN event_genres ON event_genres.genre_id = genres.id
JOIN events ON events.id = event_genres.event_id
GROUP BY genres.id, genres.name
HAVING COUNT(events.id) >= 2
ORDER BY genres.name;
