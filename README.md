# Tickethall

The database of an event ticket booking service, built lesson by
lesson in **Databases from Zero** on
[devfoxlabs.com](https://www.devfoxlabs.com). Every person, venue and event
in this repository is invented.

## Start the database

You need Docker with Docker Compose. In this folder:

```bash
cp .env.example .env    # then choose your own password in .env
docker compose up -d --wait
```

On Windows PowerShell, copy the file with
`Copy-Item .env.example .env`.

PostgreSQL then listens on `localhost`, port `5432`, for this
computer only. Connect from the terminal:

```bash
docker compose exec db psql -U tickethall_admin -d tickethall
```

From a GUI client, use host `localhost`, port `5432`, database
`tickethall`, user `tickethall_admin` and the password from `.env`.

Run a file of `sql/` from inside `psql`, where the folder is
mounted read-only at `/sql`:

```text
\i /sql/02-01-events.sql
```

From Module 5 on, the schema changes only through migrations: the
files in `migrations/`, applied by [dbmate](https://github.com/amacneil/dbmate),
which runs in its own container. A new copy of the database runs
the files of `sql/` first, then every migration:

```bash
docker compose run --rm dbmate up
```

`docker compose run --rm dbmate status` lists which migrations this
database has run. Each one runs once, in a transaction, and is
recorded in the table `schema_migrations`.

From Module 7 on, the same command also starts MongoDB, on
`localhost`, port `27017`, for this computer only. Connect with
`mongosh` inside its container, type the `MONGO_PASSWORD` from
`.env` when it asks, then switch to Tickethall's database:

```bash
docker compose exec mongo mongosh -u tickethall_admin
```

```text
use tickethall
```

The folder `mongo/` is mounted read-only at `/mongo`; run one of its
files from inside `mongosh` with `load('/mongo/07-01-event-details.js')`.

From lesson 7.3 on, it also starts Redis, on `localhost`, port
`6379`, for this computer only, with the `REDIS_PASSWORD` from
`.env`. Inside its container, `redis-cli` finds the password in the
variable `REDISCLI_AUTH`, so you connect without typing it:

```bash
docker compose exec redis redis-cli
```

The folder `redis/` is mounted read-only at `/redis`; each file holds
Redis commands, one a line. Run one from the terminal with
`docker compose exec -T redis sh -c 'redis-cli < /redis/07-03-event-keys.redis'`.

Stop it with `docker compose down`. The data stays in the volumes
`tickethall_tickethall-data`, `tickethall_tickethall-mongo` and
`tickethall_tickethall-redis` until you delete them with
`docker compose down -v`.

## This copy is local

Everything here runs on your own computer: the **local**
environment. psql shows it in its prompt, `local tickethall=#`,
because `compose.yaml` hands it the file `psqlrc` (lesson 8.1).

A database that is not yours, such as a team's staging copy or a
live site's production database, is changed by other rules:

1. Check where you are before every statement: the prompt and
   `\conninfo`.
2. Open the session read-only:
   `SET default_transaction_read_only = on;`.
3. Change the schema only with a migration, and data only with a
   reviewed file in `sql/`, tried on staging first.
4. Run that file inside `BEGIN READ WRITE;`, read the count it
   prints, and `COMMIT` only when it is the count you planned.
   Otherwise `ROLLBACK`.
5. Have a fresh backup before a big change, and know that it
   restores (below).
6. Real people's data stays in production: never on a laptop,
   in staging, in a chat or in an AI tool.

## Back up and restore

The folder `backups/` is mounted at `/backups` in the `db`
container (lesson 8.2). Make it once with `mkdir backups`; Git
ignores it, because a backup holds the data itself. Open a shell
in the container, then save the whole database to one file in
`pg_dump`'s custom format:

```bash
docker compose exec db bash
pg_dump -U tickethall_admin -d tickethall -Fc -f /backups/tickethall.dump
```

A backup counts only once it has been restored. Restore it into a
new, empty database, never over the one you copied, and compare
the row counts of both with `sql/08-02-row-counts.sql`:

```bash
createdb -U tickethall_admin tickethall_restore
time pg_restore -U tickethall_admin -d tickethall_restore /backups/tickethall.dump
psql -U tickethall_admin -d tickethall_restore -f /sql/08-02-row-counts.sql
dropdb -U tickethall_admin tickethall_restore
```

`pg_restore --data-only --table=order_items` brings back one
table's rows from the file. `pg_dump` saves PostgreSQL only: the
details in MongoDB are not in the file, and Redis holds copies
that can be built again.

## Working with an AI agent

A coding agent is an AI tool that reads and writes files and runs
commands in your terminal (lesson 8.5). It may work on this copy
only, and every change it proposes waits for a person to read it.
`AGENTS.md` holds its rules: many agents read that file when they
start, and the others can be told to read it.

1. Keep only local addresses in this folder and in the terminal the
   agent uses: no staging or production `DATABASE_URL`.
2. Set the agent to ask before every command that changes
   something, and never answer "don't ask again" for `dbmate` or
   `psql`.
3. Read each migration it writes before it runs: what its up part
   changes (the schema only, or rows too), every name against
   `\d`, whether its down part undoes all of it, and what it does
   in a database with other rows.
4. Back up first, then run `dbmate up` yourself; `dbmate rollback`
   and `dbmate up` again prove the down part on your laptop.

## Run the scripts

From Module 5, `python/` and `typescript/` hold the same scripts in
two languages. Each reads the connection string from the variable
`DATABASE_URL`, which the run command loads from `.env`; the
password never sits in the code. Use one language or both.

Python needs [uv](https://docs.astral.sh/uv/); it installs Python
and the driver, psycopg, by itself:

```bash
cd python
uv run --env-file ../.env events.py
```

TypeScript needs Node.js 24 or newer, which runs `.ts` files
itself. Install the driver, node-postgres (`pg`), once:

```bash
cd typescript
npm install
node --env-file=../.env events.ts
```

`events_in_city` asks for a city and `buyer_orders` for an email.
Both send what a person types as a parameter, never glued into the
SQL.

`city_page_sql`, `city_page_builder` and `city_page_orm` print one
city's venues and events three ways: SQL written by hand, a query
builder and an ORM (object-relational mapper). Python uses
SQLAlchemy for both, TypeScript uses Drizzle; each describes the
tables in `tables.py` or `tables.ts`. The builder and ORM scripts
print the SQL they send before the rows.

`cancel_order` asks for an order and a reason, then cancels the
order and records its refund inside one transaction: both are
saved, or, when a step fails, neither is.

`place_order` asks for an email and seat ids (`8, 9`) and places one
order for them inside a transaction. PostgreSQL picks the order's id;
a seat that is sold or does not exist stops the script and leaves no
order behind.

`event_page` (from Module 7) asks for an event id and prints that
event's page. It asks Redis first: a page kept there is a cache hit.
On a miss it builds the page from the event's row in PostgreSQL and
its details in MongoDB, keeps it in Redis for 300 seconds, and
prints it. It reads `MONGO_URL` and `REDIS_URL` from `.env` as well,
and needs the MongoDB and Redis clients: `pymongo` and `redis` in
Python, `mongodb` and `redis` in TypeScript, installed by `uv run`
and `npm install`.

## What each tag holds

| Tag | After | What it adds |
| --- | --- | --- |
| `l1-m1` | Level 1, Module 1 | PostgreSQL 17 in Docker with a named volume |
| `l1-m2` | Level 1, Module 2 | Tables `events` and `venues` in `sql/`, mounted at `/sql`; nine events (one with no price yet, `NULL`), three venues, the home page's, the events page's and the venues page's queries; the changes of lesson 2.5, leaving eight events; then both tables built again with rules (primary key, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`), the "what's on" queries, and three bad rows that must be refused (`*.refused.sql`) |
| `l1-m3` | Level 1, Module 3 | `events` built again with `venue_id`, a foreign key to `venues`; `genres` and the table of pairs `event_genres` (many-to-many, `ON DELETE CASCADE` from events); venue 4, Ponte Club, with no events, genre 7, Folk, with none, the genres page's joins, the genres report's counts (`GROUP BY`, `HAVING`), the pages' lists with a subquery, `EXISTS`, `UNION ALL` and `WITH`; then `seats`, `orders` and `order_items`, the "tickets sold per event" report, and three checks that must find no rows (`*.check.sql`) |
| `l1-m4` | Level 1, Module 4 | `sql/04-01-relationships.sql`, every foreign key read from `information_schema` (the lines of the ER diagram); `staff_members` and the table of pairs `venue_staff_members` (door staff, many-to-many with venues); the naming rules as a check (`04-01-names.check.sql`); `waitlist_entries`, the waiting list of a sold-out event; `refunds`, every column with its chosen type (an identity `id`, `numeric` money, a `CHECK` list, `timestamptz`); `promo_codes` and the table of pairs `promo_code_events`, the reviewed design of the module's project step. Thirteen tables, twelve foreign keys |
| `l1-m5` | Level 1, Module 5 | `DATABASE_URL` in `.env.example`; `python/` (uv, psycopg) and `typescript/` (Node.js, node-postgres) with `events` and `venues` scripts that read the connection string from the environment; `events_in_city` and `buyer_orders`, which ask for a city or an email and send it as a parameter, and a CI step that runs them with injection inputs; the city page written three ways (SQL by hand, a query builder, an ORM: SQLAlchemy in Python, Drizzle in TypeScript), with the SQL each sends printed, and `buyer_orders_builder`; Eli's and Fay's orders placed in transactions (`sql/05-04-*`), one with a mistyped seat that must leave nothing behind, and `cancel_order`, which cancels an order and refunds it in one transaction; `migrations/` run by dbmate (a `dbmate` service in `compose.yaml`): `orders.id` becomes an identity and `orders.placed_at` records when an order was placed; three seats for the Harbour Jazz Trio and `place_order`, which places a whole order or none of it |
| `l1-m6` | Level 1, Module 6 | A test bench for indexes: `load_test_tickets`, a million invented tickets made with `generate_series` (`sql/06-01-*`), on your laptop only, not part of the schema; searched by its indexed `code` and by its unindexed `buyer_email`; a second bench of a million invented events in a thousand invented venues (`sql/06-02-load-test-events.sql`), to measure the search for events by date and city; the migration `events_starts_at_index`, an index on `events.starts_at` for that search, and the search itself (`sql/06-02-events-by-date-and-city.sql`) |
| `l1-m7` | Level 1, Module 7 | MongoDB 8 in `compose.yaml` (service `mongo`, its own password `MONGO_PASSWORD` in `.env`, volume `tickethall-mongo`, `mongo/` mounted at `/mongo`); the collection `event_details`, one document of details per event, its `_id` the event's id in PostgreSQL, written with `insertOne`, `insertMany`, `updateOne` and `updateMany` (`mongo/07-01-*.js`); queried with comparison and logical operators, `$exists`, dot notation, a projection, `sort` and `limit`, and changed with `$set`, `$inc` and `$unset` (`mongo/07-02-*.js`); a check of what it must hold after each lesson (`*.check.js`); Redis 8 (service `redis`, its own password `REDIS_PASSWORD`, volume `tickethall-redis`, `redis/` mounted at `/redis`): each event's page under `event:<id>:page` and a view counter under `event:<id>:views`, written with `SET`, `INCR` and `DEL` (`redis/07-03-*.redis`); pages kept for a set number of seconds with `EXPIRE` and `SET ... EX`, read with `TTL`, made permanent with `PERSIST`, and an event page cached by hand (`redis/07-04-*.redis`); a check of the keys it must hold (`*.check.redis` against `*.check.out`); the Late Jazz Session's sign-up, found by a field inside it, and the Poetry Slam's rules (`mongo/07-05-*.js`), and `event_page` in Python and TypeScript, which caches each event's page in Redis for 300 seconds (`MONGO_URL` and `REDIS_URL` in `.env`) |
| `l1-m8` | Level 1, Module 8 | `psqlrc`, handed to psql by `compose.yaml`, so its prompt names the environment (`local tickethall=#`); Cais Garden's capacity and Ben's new email, each a reviewed file run inside `BEGIN READ WRITE` (`sql/08-01-*.sql`); a change refused in a read-only session (`08-01-read-only.refused.sql`); `backups/`, mounted at `/backups` and kept out of Git, for `pg_dump`'s files, and `sql/08-02-row-counts.sql`, the row counts that show a restored copy is whole; tickets sold and revenue per venue (`sql/08-03-sales-by-venue.sql`, written with an AI tool's help from the schema alone, no rows) and per city (`08-03-sales-by-city.sql`), each checked against every paid ticket listed one by one (`08-03-paid-tickets.sql`) and the paid orders' total; four kinds of wrong AI answer, each fixed and checked: money per event summed once per ticket, not once per order (`sql/08-04-revenue-by-event.sql`), the Lumen Quartet's tickets without buyers' emails (`08-04-lumen-quartet-tickets.sql`), Rua Stage's capacity and Fay's waitlist entry, each with a `WHERE` that picks one row (`08-04-rua-stage-capacity.sql`, `08-04-fay-waitlist.sql`), and a check that nothing else changed (`08-04-one-row-each.check.sql`); `AGENTS.md`, the rules a coding agent works by on this local copy; the migrations an agent proposed and a person read before they ran: every venue must have a capacity (`venues_capacity_not_null`), each waitlist entry says how many tickets it wants (`waitlist_entries_tickets`, with a down part that drops only that column) and an event on sale must have a price (`events_on_sale_price`), each with a change that must be refused (`sql/08-05-*.refused.sql`); people waiting per event, every event listed (`sql/08-05-waitlist-per-event.sql`, an AI answer's `COUNT(*)` fixed) |

## Checks

`.github/workflows/check.yml` starts the database with this
`compose.yaml`, checks that a database survives a new container,
and runs every file in `sql/` in name order with
`psql -v ON_ERROR_STOP=1`, with each lesson's migrations before the
first file written after that lesson (5.5's, then 8.5's): each
migration must also roll back and apply again.
A file named `*.refused.sql` must fail:
its first line is `-- expect: <text>`, and the error must contain
that text. A file named `*.check.sql` is a query that lists bad
rows: it must find none. The checks run after every other file, on
the finished database. Then a backup made with `pg_dump` is restored
into a new database, whose row counts must match, and one table
deleted by mistake must come back from it. Then every file in `mongo/` runs in name order
in MongoDB's database `tickethall`, and each `*.check.js` stops the
run when a collection holds other documents than the lessons show. Then every file in `redis/` runs in name order through
`redis-cli`, and each `*.check.redis` must print its `*.check.out`
line by line, where `[1-9]*` stands for a TTL above 0. A last step
checks that a key is gone once its lifetime runs out. Last, every script in `python/` and
`typescript/` runs and must print exactly the rows its lesson
shows. `event_page` must build the Late Jazz Session's page on a
cache miss, then hand it back from Redis with a lifetime of at most
300 seconds.
