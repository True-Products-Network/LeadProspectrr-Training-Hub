-- Check if description column exists
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'help_articles' 
ORDER BY ordinal_position;

-- Check articles with their category slugs
SELECT a.title, a.category_id, c.name as category_name, c.slug as category_slug
FROM help_articles a
JOIN help_categories c ON a.category_id = c.id
WHERE a.status = 'published'
ORDER BY c.slug, a.sort_order;
