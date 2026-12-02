-- Lesson 2.4: an event whose price is not set yet.
\set ON_ERROR_STOP on

INSERT INTO events (id, name, starts_at, price, on_sale)
VALUES
  (9, 'Poetry Slam', '2027-06-26 20:00+01', NULL, false);
