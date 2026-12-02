# Lesson 5.2: the events in one city, with the city as a parameter.
import os
import sys

import psycopg

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

city = input("City: ")
query = """
    SELECT events.name, events.price
    FROM events JOIN venues ON venues.id = events.venue_id
    WHERE venues.city = %s ORDER BY events.starts_at
"""

with psycopg.connect(database_url) as connection:
    rows = connection.execute(query, [city]).fetchall()

for row in rows:
    print(row)
