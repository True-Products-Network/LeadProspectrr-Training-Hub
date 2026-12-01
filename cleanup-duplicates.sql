-- Show duplicate articles by slug
SELECT slug, COUNT(*) as count, array_agg(id) as ids
FROM help_articles
GROUP BY slug
HAVING COUNT(*) > 1;

-- Show duplicate tours by name
SELECT name, COUNT(*) as count, array_agg(id) as ids
FROM help_tours
GROUP BY name
HAVING COUNT(*) > 1;
