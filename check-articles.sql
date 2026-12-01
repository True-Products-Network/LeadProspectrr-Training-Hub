-- Show all articles grouped by category
SELECT 
  c.name as category,
  a.title,
  a.slug,
  a.status,
  a.created_at
FROM help_articles a
LEFT JOIN help_categories c ON a.category_id = c.id
ORDER BY c.sort_order, a.sort_order;
