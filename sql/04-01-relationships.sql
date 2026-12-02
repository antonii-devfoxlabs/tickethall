-- Lesson 4.1: every foreign key, the lines of the ER diagram.
\set ON_ERROR_STOP on

SELECT key_column_usage.table_name,
       key_column_usage.column_name,
       constraint_column_usage.table_name AS points_at
FROM information_schema.table_constraints
JOIN information_schema.key_column_usage
  ON key_column_usage.constraint_name =
     table_constraints.constraint_name
JOIN information_schema.constraint_column_usage
  ON constraint_column_usage.constraint_name =
     table_constraints.constraint_name
WHERE table_constraints.constraint_type = 'FOREIGN KEY'
ORDER BY points_at, key_column_usage.table_name;
