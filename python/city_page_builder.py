# Lesson 5.3: the same page, with SQLAlchemy as a query builder.
import os
import sys

from sqlalchemy import create_engine, select

from tables import Event, Venue

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

# SQLAlchemy wants the driver in the URL: postgresql+psycopg://…
sqlalchemy_url = database_url.replace("postgres:", "postgresql+psycopg:")
engine = create_engine(sqlalchemy_url, echo=True)

city = input("City: ")
query = (
    select(Venue.name, Event.name)
    .join(Event, Event.venue_id == Venue.id)
    .where(Venue.city == city)
    .order_by(Venue.name, Event.starts_at)
)

with engine.connect() as connection:
    rows = connection.execute(query).all()

for row in rows:
    print(row)
