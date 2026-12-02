-- Lesson 2.6: venues again, now with rules on every row.
\set ON_ERROR_STOP on

DROP TABLE venues;

CREATE TABLE venues (
  id integer PRIMARY KEY,
  name text NOT NULL,
  city text NOT NULL,
  capacity integer CHECK (capacity > 0),
  UNIQUE (name, city)
);

INSERT INTO venues (id, name, city, capacity)
VALUES
  (1, 'Harbour Hall', 'Lisbon', 1200),
  (2, 'Rua Stage', 'Porto', 350),
  (3, 'Cais Garden', 'Lisbon', NULL);
