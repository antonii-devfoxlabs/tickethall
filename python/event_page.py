# Lesson 7.5: an event's page, from Redis while it lasts, built anew
# from PostgreSQL and MongoDB when it is gone.
import os
import sys

import psycopg
import redis
from pymongo import MongoClient

PAGE_LIFETIME = 300  # seconds

for name in ["DATABASE_URL", "MONGO_URL", "REDIS_URL"]:
    if name not in os.environ:
        sys.exit(f"{name} is not set: use --env-file with your .env")

event_id = int(input("Event id: "))
key = f"event:{event_id}:page"

cache = redis.from_url(os.environ["REDIS_URL"], decode_responses=True)
page = cache.get(key)
if page is not None:
    print(f"Cache hit: {cache.ttl(key)} seconds left")
    print(page)
    sys.exit()

with psycopg.connect(os.environ["DATABASE_URL"]) as connection:
    event = connection.execute(
        "SELECT name, price FROM events WHERE id = %s", [event_id]
    ).fetchone()
if event is None:
    sys.exit(f"No event {event_id}")
name, price = event

mongo = MongoClient(os.environ["MONGO_URL"])
details = mongo.tickethall.event_details.find_one({"_id": event_id})
if details is None:
    details = {}

parts = [f"<h1>{name}</h1>", f"<p>{price}</p>"]
if "lineup" in details:
    parts.append(f"<p>Line-up: {', '.join(details['lineup'])}</p>")
if "min_age" in details:
    parts.append(f"<p>Age {details['min_age']} and over</p>")
if "sign_up" in details:
    sign_up = details["sign_up"]
    parts.append(
        f"<p>Sign-up from {sign_up['opens']}, {sign_up['slots']} slots</p>"
    )
page = "".join(parts)

cache.set(key, page, ex=PAGE_LIFETIME)
print("Cache miss: built from PostgreSQL and MongoDB")
print(page)
