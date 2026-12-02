-- Lesson 3.1, Your turn: genres, and which event has which.
\set ON_ERROR_STOP on

CREATE TABLE genres (
  id integer PRIMARY KEY,
  name text NOT NULL UNIQUE
);

CREATE TABLE event_genres (
  event_id integer REFERENCES events (id) ON DELETE CASCADE,
  genre_id integer REFERENCES genres (id),
  PRIMARY KEY (event_id, genre_id)
);

INSERT INTO genres (id, name)
VALUES
  (1, 'Classical'),
  (2, 'Jazz'),
  (3, 'Comedy'),
  (4, 'Fado'),
  (5, 'Dance'),
  (6, 'Spoken word');

INSERT INTO event_genres (event_id, genre_id)
VALUES
  (1, 1),
  (1, 2),
  (2, 3),
  (3, 2),
  (4, 4),
  (5, 3),
  (5, 6),
  (7, 5),
  (8, 2),
  (9, 6);
