# Lesson 5.3, Your turn: one buyer's orders, with the query builder.
import os
import sys

from sqlalchemy import create_engine, select

from tables import Order

database_url = os.environ.get("DATABASE_URL")
if database_url is None:
    sys.exit("DATABASE_URL is not set: use --env-file with your .env")

# SQLAlchemy wants the driver in the URL: postgresql+psycopg://…
sqlalchemy_url = database_url.replace("postgres:", "postgresql+psycopg:")
engine = create_engine(sqlalchemy_url, echo=True)

email = input("Email: ")
query = (
    select(Order.id, Order.status, Order.total)
    .where(Order.buyer_email == email)
    .order_by(Order.id)
)

with engine.connect() as connection:
    rows = connection.execute(query).all()

for row in rows:
    print(row)
