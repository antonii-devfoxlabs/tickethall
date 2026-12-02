-- expect: violates check constraint "events_price_check"
-- Lesson 2.6, project step: a price below zero.
INSERT INTO events (id, name, starts_at, price)
VALUES (10, 'Jazz Brunch', '2027-07-04 11:00+01', -16.00);
