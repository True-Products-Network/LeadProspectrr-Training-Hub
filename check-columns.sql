-- Check if description column exists on help_articles
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'help_articles' 
ORDER BY ordinal_position;
