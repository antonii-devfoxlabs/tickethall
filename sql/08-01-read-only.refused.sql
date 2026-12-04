-- expect: cannot execute UPDATE in a read-only transaction
-- Lesson 8.1: a session made read-only refuses every change.
SET default_transaction_read_only = on;
UPDATE venues SET capacity = 150 WHERE id = 3;
