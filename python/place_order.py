# Lesson 5.5: place an order for one or more seats, all or nothing.
import os
import sys

import psycopg

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

email = input("Email: ")
seats = input("Seats: ").split(",")
new_order = """
    INSERT INTO orders (buyer_email, status, total)
    VALUES (%s, 'paid', 0)
    RETURNING id
"""
add_ticket = """
    INSERT INTO order_items (order_id, seat_id, price)
    SELECT %s, seats.id, events.price
    FROM seats
    JOIN events ON events.id = seats.event_id
    WHERE seats.id = %s
      AND NOT EXISTS (
        SELECT 1
        FROM order_items
        JOIN orders ON orders.id = order_items.order_id
        WHERE order_items.seat_id = seats.id
          AND orders.status = 'paid'
      )
    RETURNING seat_id
"""
set_total = """
    UPDATE orders
    SET total = (
      SELECT SUM(price)
      FROM order_items
      WHERE order_items.order_id = orders.id
    )
    WHERE id = %s
    RETURNING total
"""

with psycopg.connect(database_url) as connection:
    with connection.transaction():
        order_id = connection.execute(new_order, [email]).fetchone()[0]
        for seat in seats:
            seat_id = seat.strip()
            values = [order_id, seat_id]
            row = connection.execute(add_ticket, values).fetchone()
            if row is None:
                sys.exit(f"Seat {seat_id} is sold or does not exist")
        total = connection.execute(set_total, [order_id]).fetchone()[0]

print(f"Order {order_id} placed, total {total}")
