-- Check if embedding column exists and its type
SELECT column_name, data_type, udt_name 
FROM information_schema.columns 
WHERE table_name = 'help_articles' AND column_name = 'embedding';

-- Check RLS policies on help_articles
SELECT policyname, permissive, roles, cmd, qual, with_check
FROM pg_policies 
WHERE tablename = 'help_articles';
