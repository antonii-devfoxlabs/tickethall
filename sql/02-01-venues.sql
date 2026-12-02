-- Lesson 2.1, Your turn: the places where events happen.
\set ON_ERROR_STOP on

CREATE TABLE venues (
  id integer,
  name text,
  city text,
  capacity integer
);

INSERT INTO venues (id, name, city, capacity)
VALUES
  (1, 'Harbour Hall', 'Lisbon', 1200),
  (2, 'Rua Stage', 'Porto', 350);
