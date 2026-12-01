-- Debug and fix role assignment
-- Check what roles exist for the user's account

-- First, let's see what account the user belongs to
SELECT id, email, account_id FROM users WHERE id = 'da581a7c-41fa-4925-a273-3023143b863f';

-- Check roles for that account
SELECT * FROM roles WHERE account_id = '0c7856e8-571c-439e-a0c9-7a80b33a6f1c';

-- Check all user_roles for this user
SELECT * FROM user_roles WHERE user_id = 'da581a7c-41fa-4925-a273-3023143b863f';

-- The role might be in a different account. Let's check all platform_admin roles
SELECT r.id as role_id, r.account_id, r.name, ur.user_id
FROM roles r
LEFT JOIN user_roles ur ON r.id = ur.role_id
WHERE r.name = 'platform_admin';
