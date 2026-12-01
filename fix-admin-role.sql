-- Fix admin access for help module
-- The user da581a7c... is the auth-linked one but has no role
-- We need to either:
-- 1. Copy the platform_admin role to the auth user, OR
-- 2. Add an 'admin' role check that includes platform_admin

-- Option 1: Assign existing platform_admin role to auth-linked user
INSERT INTO user_roles (user_id, role_id)
VALUES (
  'da581a7c-41fa-4925-a273-3023143b863f',
  'eee99528-da13-4605-bb62-edb0cd607b84'
)
ON CONFLICT DO NOTHING;

-- Option 2 (backup): Create 'admin' role if it doesn't exist and assign
-- First check if admin role exists for this account
INSERT INTO roles (account_id, name, permission_keys)
SELECT 
  '0c7856e8-571c-439e-a0c9-7a80b33a6f1c',
  'admin',
  ARRAY['admin', 'user.manage', 'content.manage', 'analytics.view']
WHERE NOT EXISTS (
  SELECT 1 FROM roles 
  WHERE account_id = '0c7856e8-571c-439e-a0c9-7a80b33a6f1c' 
  AND name = 'admin'
);

-- Assign admin role to auth-linked user (if we created it above)
INSERT INTO user_roles (user_id, role_id)
SELECT 
  'da581a7c-41fa-4925-a273-3023143b863f',
  id
FROM roles 
WHERE account_id = '0c7856e8-571c-439e-a0c9-7a80b33a6f1c' 
AND name = 'admin'
ON CONFLICT DO NOTHING;

-- Verify the fix
SELECT 
  u.id,
  u.email,
  r.name as role_name,
  r.permission_keys
FROM users u
JOIN user_roles ur ON u.id = ur.user_id
JOIN roles r ON ur.role_id = r.id
WHERE u.id = 'da581a7c-41fa-4925-a273-3023143b863f';
