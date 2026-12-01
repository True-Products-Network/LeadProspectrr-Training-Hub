-- Delete older duplicate articles (05:57 batch), keeping the seeded ones (06:04 batch)
-- These are the ones that existed before my seed SQL

DELETE FROM help_page_associations WHERE article_id IN (
  SELECT id FROM help_articles WHERE created_at < '2026-12-01 06:00:00'
);

DELETE FROM help_articles WHERE created_at < '2026-12-01 06:00:00';

-- Verify counts
SELECT COUNT(*) as article_count FROM help_articles;
SELECT COUNT(*) as category_count FROM help_categories;
SELECT COUNT(*) as tour_count FROM help_tours;

-- Show remaining articles
SELECT 
  c.name as category,
  a.title,
  a.slug
FROM help_articles a
LEFT JOIN help_categories c ON a.category_id = c.id
ORDER BY c.sort_order, a.sort_order;
