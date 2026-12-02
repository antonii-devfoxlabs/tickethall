# Lesson 5.2, Your turn: one buyer's orders, with the email as a parameter.
import os
import sys

import psycopg

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")
if len(sys.argv) < 2:
    sys.exit("Give an email: buyer_orders.py ana@example.com")

email = sys.argv[1]
query = """
    SELECT id, status, total
    FROM orders
    WHERE buyer_email = %s ORDER BY id
"""

with psycopg.connect(database_url) as connection:
    rows = connection.execute(query, [email]).fetchall()

for row in rows:
    print(row)
