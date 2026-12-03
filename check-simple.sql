-- Simple check
SELECT title, embedding IS NULL as is_null
FROM help_articles
LIMIT 3;
