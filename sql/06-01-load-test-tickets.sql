-- Lesson 6.1: a test bench of 100,000 invented tickets, to measure
-- searches on. It is not part of Tickethall's schema: run it on
-- your own laptop only. 06-01-more-load-test-tickets.sql adds more.
\set ON_ERROR_STOP on

DROP TABLE IF EXISTS load_test_tickets;

CREATE TABLE load_test_tickets (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  code text NOT NULL UNIQUE,
  buyer_email text NOT NULL,
  sold_at timestamptz NOT NULL
);

-- One ticket for each number from 1 to 100,000: ticket 42 gets
-- the code T0000042 and the buyer buyer42@example.com.
INSERT INTO load_test_tickets (code, buyer_email, sold_at)
SELECT 'T' || lpad(n::text, 7, '0'),
       'buyer' || n || '@example.com',
       '2027-01-01 00:00 Europe/Lisbon'::timestamptz
         + n * interval '30 seconds'
FROM generate_series(1, 100000) AS n;
