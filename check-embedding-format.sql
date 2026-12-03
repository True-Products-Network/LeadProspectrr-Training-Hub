-- Check the actual format of stored embeddings
SELECT 
  title,
  pg_typeof(embedding) as embedding_type,
  embedding::text as embedding_text_preview
FROM help_articles 
WHERE embedding IS NOT NULL
LIMIT 1;

-- Check if vector extension is working
SELECT * FROM pg_extension WHERE extname = 'vector';
