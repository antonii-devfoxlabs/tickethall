# Lesson 5.3: the same page, with SQLAlchemy as an ORM.
import os
import sys

from sqlalchemy import create_engine, select
from sqlalchemy.orm import Session

from tables import Venue

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

# SQLAlchemy wants the driver in the URL: postgresql+psycopg://…
sqlalchemy_url = database_url.replace("postgres:", "postgresql+psycopg:")
engine = create_engine(sqlalchemy_url, echo=True)

city = input("City: ")

with Session(engine) as session:
    venues = session.scalars(
        select(Venue).where(Venue.city == city).order_by(Venue.name)
    )
    for venue in venues:
        for event in venue.events:
            print(venue.name, "|", event.name)
