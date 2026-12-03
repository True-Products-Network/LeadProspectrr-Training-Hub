-- Check all tours and their target pages
SELECT id, name, target_pages, status, priority
FROM help_tours
ORDER BY priority, name;

-- Check if any tours have steps with targets
SELECT t.name, jsonb_array_length(t.steps) as step_count,
       t.steps->0->>'target' as first_target,
       t.steps->0->>'title' as first_title
FROM help_tours t
ORDER BY t.name;
