-- expect: violates unique constraint "events_name_starts_at_key"
-- Lesson 2.6, project step: the Lumen Quartet again, under a new id.
INSERT INTO events (id, name, starts_at, price, on_sale)
VALUES (10, 'Lumen Quartet', '2027-05-14 20:00+01', 35.00, true);
