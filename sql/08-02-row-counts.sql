-- Lesson 8.2: how many rows each table holds. Run it on a database and
-- on its restored copy: a restore worked when both lists are the same.
SELECT 'event_genres' AS table_name, COUNT(*) AS row_count
FROM event_genres
UNION ALL SELECT 'events', COUNT(*) FROM events
UNION ALL SELECT 'genres', COUNT(*) FROM genres
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'promo_code_events', COUNT(*) FROM promo_code_events
UNION ALL SELECT 'promo_codes', COUNT(*) FROM promo_codes
UNION ALL SELECT 'refunds', COUNT(*) FROM refunds
UNION ALL SELECT 'schema_migrations', COUNT(*) FROM schema_migrations
UNION ALL SELECT 'seats', COUNT(*) FROM seats
UNION ALL SELECT 'staff_members', COUNT(*) FROM staff_members
UNION ALL SELECT 'venue_staff_members', COUNT(*) FROM venue_staff_members
UNION ALL SELECT 'venues', COUNT(*) FROM venues
UNION ALL SELECT 'waitlist_entries', COUNT(*) FROM waitlist_entries;
