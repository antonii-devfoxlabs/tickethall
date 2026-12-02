-- Lesson 2.1: Tickethall's first table and its first three events.
\set ON_ERROR_STOP on

CREATE TABLE events (
  id integer,
  name text,
  starts_at timestamptz,
  price numeric(8, 2),
  on_sale boolean
);

INSERT INTO events (id, name, starts_at, price, on_sale)
VALUES
  (1, 'Lumen Quartet', '2027-05-14 20:00+01', 35.00, true),
  (2, 'Night of Comedy', '2027-05-21 21:00+01', 18.50, true),
  (3, 'Harbour Jazz Trio', '2027-06-02 19:30+01', 42.00, false);
