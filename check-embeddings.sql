-- Check if articles have embeddings
SELECT 
  title,
  slug,
  CASE 
    WHEN embedding IS NULL THEN 'No embedding'
    ELSE 'Has embedding'
  END as embedding_status
FROM help_articles
WHERE status = 'published'
ORDER BY title;

-- Count articles with/without embeddings
SELECT 
  COUNT(*) FILTER (WHERE embedding IS NOT NULL) as with_embedding,
  COUNT(*) FILTER (WHERE embedding IS NULL) as without_embedding,
  COUNT(*) as total
FROM help_articles
WHERE status = 'published';
