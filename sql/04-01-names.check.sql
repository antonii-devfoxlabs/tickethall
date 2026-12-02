-- Lesson 4.1: tables and columns that break the naming rules.
\set ON_ERROR_STOP on

SELECT 'table' AS kind, table_name AS name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND (table_name <> lower(table_name)
       OR table_name LIKE '% %'
       OR table_name NOT LIKE '%s')
UNION ALL
SELECT 'column', table_name || '.' || column_name
FROM information_schema.columns
WHERE table_schema = 'public'
  AND (column_name <> lower(column_name)
       OR column_name LIKE '% %')
ORDER BY kind, name;
