-- Lesson 2.3: one more event, late on the last day of June.
\set ON_ERROR_STOP on

INSERT INTO events (id, name, starts_at, price, on_sale)
VALUES
  (8, 'Late Jazz Session', '2027-06-30 22:00+01', 15.00, true);
