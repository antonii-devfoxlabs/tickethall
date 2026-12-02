-- Lesson 2.3, Your turn: three queries for the events page.
\set ON_ERROR_STOP on

-- Ticket printer: names longer than 14 characters.
SELECT upper(name) AS ticket_title, length(name) AS letters
FROM events
WHERE length(name) > 14
ORDER BY letters DESC, name;

-- Night out: on sale, "night" anywhere, any capital letters.
SELECT name, starts_at
FROM events
WHERE name ILIKE '%night%' AND on_sale
ORDER BY starts_at;

-- June: every event in June 2027, with its price label.
SELECT name, price,
  CASE
    WHEN price < 20.00 THEN 'Budget'
    WHEN price < 30.00 THEN 'Standard'
    ELSE 'Premium'
  END AS price_band
FROM events
WHERE starts_at >= '2027-06-01' AND starts_at < '2027-07-01'
ORDER BY starts_at;
