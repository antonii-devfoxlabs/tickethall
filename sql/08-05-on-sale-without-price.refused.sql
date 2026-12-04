-- expect: violates check constraint "events_on_sale_price_check"
-- Lesson 8.5, project step: an event on sale must have a price.
UPDATE events SET price = NULL WHERE id = 1;
