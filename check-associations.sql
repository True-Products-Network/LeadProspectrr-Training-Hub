-- Check page associations
SELECT 
  a.title,
  pa.page_route,
  pa.section
FROM help_page_associations pa
JOIN help_articles a ON pa.article_id = a.id
ORDER BY pa.page_route, pa.sort_order;
