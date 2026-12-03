-- Lesson 6.1: 900,000 more invented tickets, numbers 100,001 to
-- 1,000,000, so the test bench holds a million.
\set ON_ERROR_STOP on

INSERT INTO load_test_tickets (code, buyer_email, sold_at)
SELECT 'T' || lpad(n::text, 7, '0'),
       'buyer' || n || '@example.com',
       '2027-01-01 00:00 Europe/Lisbon'::timestamptz
         + n * interval '30 seconds'
FROM generate_series(100001, 1000000) AS n;
