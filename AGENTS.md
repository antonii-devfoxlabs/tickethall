# Rules for AI agents working on Tickethall

This copy of Tickethall runs on one laptop, with invented data
(lesson 8.5 of Databases from Zero). A person reads every change
before it runs.

1. Work only with the local database that `compose.yaml` starts.
   Never connect to any other database, and never ask for its
   address or password.
2. Read with psql inside the `db` container, and start each
   session with `SET default_transaction_read_only = on;`.
3. Never change rows yourself: no `INSERT`, `UPDATE` or `DELETE`.
   A data change is a file in `sql/` that a person reads and runs.
4. Change the schema only with a new file in `migrations/`. Never
   edit a migration that has already run.
5. A migration changes the schema only. If old rows stand in its
   way, stop and say so; never fill them with a value you chose.
6. Every migration has a down part that undoes its whole up part.
7. Never run `dbmate up` or `dbmate rollback`: show the file and
   wait. The person reads it, backs up, and runs it.
8. Do not open or print `.env`, and never write a password into
   a file.
