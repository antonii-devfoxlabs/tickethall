# Lesson 5.3: one city's venues and events, in SQL you write yourself.
import os
import sys

import psycopg

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

city = input("City: ")
query = """
    SELECT venues.name AS venue, events.name AS event
    FROM venues JOIN events ON events.venue_id = venues.id
    WHERE venues.city = %s
    ORDER BY venues.name, events.starts_at
"""

with psycopg.connect(database_url) as connection:
    rows = connection.execute(query, [city]).fetchall()

for row in rows:
    print(row)
