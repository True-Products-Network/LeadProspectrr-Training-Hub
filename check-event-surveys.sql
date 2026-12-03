-- Check if event_surveys has data for this event
SELECT 
    es.id,
    es.event_id,
    es.survey_id,
    es.is_primary,
    es.is_active,
    s.name as survey_name
FROM event_surveys es
JOIN surveys s ON es.survey_id = s.id
WHERE es.event_id = 'd2f2a886-30c4-4ae5-9aa4-cb07c56b0e27';
