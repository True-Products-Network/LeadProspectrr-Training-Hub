-- Check the actual format of stored embeddings
SELECT 
  title,
  pg_typeof(embedding) as embedding_type,
  embedding::text as embedding_text_preview,
  array_length(embedding::real[], 1) as array_length
FROM help_articles 
WHERE embedding IS NOT NULL
LIMIT 1;
