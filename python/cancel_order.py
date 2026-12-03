# Lesson 5.4: cancel a paid order and refund it, both or neither.
import os
import sys

import psycopg

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

order_id = input("Order: ")
reason = input("Reason: ")
cancel = """
    UPDATE orders SET status = 'cancelled'
    WHERE id = %s AND status = 'paid'
    RETURNING total
"""
refund = """
    INSERT INTO refunds (order_id, amount, reason)
    VALUES (%s, %s, %s)
"""

with psycopg.connect(database_url) as connection:
    with connection.transaction():
        row = connection.execute(cancel, [order_id]).fetchone()
        if row is None:
            sys.exit(f"Order {order_id} is not a paid order")
        total = row[0]
        connection.execute(refund, [order_id, total, reason])

print(f"Order {order_id} cancelled, {total} refunded")
