# Lesson 5.1: the first three events, read through the driver.
import os
import sys

import psycopg

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

with psycopg.connect(database_url) as connection:
    rows = connection.execute(
        "SELECT name, price FROM events ORDER BY starts_at LIMIT 3"
    ).fetchall()

for row in rows:
    print(row)
