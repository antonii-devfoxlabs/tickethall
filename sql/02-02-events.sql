-- Lesson 2.2: four more events, added after the first three.
\set ON_ERROR_STOP on

INSERT INTO events (id, name, starts_at, price, on_sale)
VALUES
  (4, 'Fado Night', '2027-06-12 21:00+01', 20.00, true),
  (5, 'Open Mic Night', '2027-05-08 20:30+01', 8.00, true),
  (6, 'Summer Choir', '2027-07-03 18:00+01', 18.50, false),
  (7, 'Tango Evening', '2027-06-19 21:30+01', 25.00, true);
