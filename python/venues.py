# Lesson 5.1, Your turn: every venue and its city.
import os
import sys

import psycopg

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

with psycopg.connect(database_url) as connection:
    rows = connection.execute(
        "SELECT name, city FROM venues ORDER BY name"
    ).fetchall()

for row in rows:
    print(row)
