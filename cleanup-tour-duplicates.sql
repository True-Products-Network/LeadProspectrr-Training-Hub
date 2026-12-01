-- Delete duplicate tours, keeping the first one created (lower UUID typically means earlier)
-- Based on the query results, we'll delete the second ID in each pair

DELETE FROM help_tours WHERE id = '2eebbb41-4aae-494a-b100-243798f250a3'; -- Getting Started duplicate
DELETE FROM help_tours WHERE id = '73ead22a-f510-44f2-9d1c-e6b407f13985'; -- Opportunity Routing duplicate
DELETE FROM help_tours WHERE id = 'd37df4be-468a-41af-8448-f72ed450e19e'; -- Speaker Profile Optimization duplicate
DELETE FROM help_tours WHERE id = '8168d25c-c5a1-4d1c-8ea4-59c09e408d39'; -- Creating an Event duplicate
DELETE FROM help_tours WHERE id = '21f570b0-d559-420f-8588-a1c4c2507a2d'; -- QR Code Sharing duplicate
DELETE FROM help_tours WHERE id = 'fd9cd0f9-6945-47c2-9474-8908cf98f330'; -- GHL Integration Setup duplicate
DELETE FROM help_tours WHERE id = '52eaed11-be3c-4864-bbbc-192b005ef0bd'; -- Setting Up Surveys duplicate
DELETE FROM help_tours WHERE id = 'f80f0cbc-58e5-417d-b9b2-656484eff6a3'; -- Collecting Testimonials duplicate
DELETE FROM help_tours WHERE id = 'e103a2b8-0ec8-4d7e-afab-2ac247ffdc16'; -- Commercial Questionnaire duplicate
DELETE FROM help_tours WHERE id = 'dc1680db-3030-4bc2-8d29-f50825b1968c'; -- Reviewing Opportunities duplicate
DELETE FROM help_tours WHERE id = 'c9e0d2e0-00a9-400f-9b1d-292ec4905ce1'; -- Reports & Analytics duplicate

-- Verify no duplicates remain
SELECT name, COUNT(*) as count
FROM help_tours
GROUP BY name
HAVING COUNT(*) > 1;
