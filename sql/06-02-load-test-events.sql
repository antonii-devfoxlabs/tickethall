-- Lesson 6.2, project step: a test bench of 1,000 invented venues
-- and 1,000,000 invented events, to measure the search by date and
-- city on. Like load_test_tickets, it is not part of Tickethall's
-- schema: run it on your own laptop only.
\set ON_ERROR_STOP on

DROP TABLE IF EXISTS load_test_events;
DROP TABLE IF EXISTS load_test_venues;

CREATE TABLE load_test_venues (
  id integer PRIMARY KEY,
  name text NOT NULL,
  city text NOT NULL
);

-- Venue 42 is "Venue 42" in Braga: the city goes round a list of
-- ten, so each city gets 100 venues.
INSERT INTO load_test_venues (id, name, city)
SELECT n,
       'Venue ' || n,
       (ARRAY['Lisbon', 'Porto', 'Braga', 'Coimbra', 'Faro',
              'Aveiro', 'Funchal', 'Viseu', 'Leiria', 'Guarda'])
         [n % 10 + 1]
FROM generate_series(1, 1000) AS n;

CREATE TABLE load_test_events (
  id integer PRIMARY KEY,
  name text NOT NULL,
  starts_at timestamptz NOT NULL,
  venue_id integer NOT NULL REFERENCES load_test_venues (id)
);

-- One event a minute, round the clock, from 1 January 2027: event
-- 42 is "Event 42" at 00:42, Lisbon time, at venue 43.
INSERT INTO load_test_events (id, name, starts_at, venue_id)
SELECT n,
       'Event ' || n,
       '2027-01-01 00:00 Europe/Lisbon'::timestamptz
         + n * interval '1 minute',
       n % 1000 + 1
FROM generate_series(1, 1000000) AS n;
