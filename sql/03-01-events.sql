-- Lesson 3.1: events again, each one now held at a venue that exists.
\set ON_ERROR_STOP on

DROP TABLE events;

CREATE TABLE events (
  id integer PRIMARY KEY,
  name text NOT NULL,
  starts_at timestamptz NOT NULL,
  price numeric(8, 2) CHECK (price >= 0),
  on_sale boolean NOT NULL DEFAULT false,
  venue_id integer NOT NULL REFERENCES venues (id),
  UNIQUE (name, starts_at)
);

INSERT INTO events (id, name, starts_at, price, on_sale, venue_id)
VALUES
  (1, 'Lumen Quartet', '2027-05-14 20:00+01', 35.00, true, 1),
  (2, 'Night of Comedy', '2027-05-21 21:00+01', 18.50, true, 2),
  (3, 'Harbour Jazz Trio', '2027-06-02 19:30+01', 42.00, false, 1),
  (4, 'Fado Night', '2027-06-12 21:00+01', 20.00, true, 3),
  (5, 'Open Mic Night', '2027-05-08 20:30+01', 8.00, true, 2),
  (7, 'Tango Evening', '2027-06-19 22:30+01', 27.50, true, 3),
  (8, 'Late Jazz Session', '2027-06-30 22:00+01', 15.00, true, 1),
  (9, 'Poetry Slam', '2027-06-26 20:00+01', 12.00, true, 2);
