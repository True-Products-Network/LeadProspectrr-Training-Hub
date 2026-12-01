-- Create platform_admin role for the correct account
INSERT INTO roles (account_id, name, permission_keys)
VALUES (
  '0c7856e8-571c-439e-a0c9-7a80b33a6f1c',
  'platform_admin',
  ARRAY['*']
)
ON CONFLICT (account_id, name) DO UPDATE SET
  permission_keys = EXCLUDED.permission_keys
RETURNING id;

-- Now assign it to the user
INSERT INTO user_roles (user_id, role_id)
SELECT 
  'da581a7c-41fa-4925-a273-3023143b863f',
  id
FROM roles
WHERE account_id = '0c7856e8-571c-439e-a0c9-7a80b33a6f1c'
AND name = 'platform_admin'
ON CONFLICT DO NOTHING;

-- Verify
SELECT 
  u.id,
  u.email,
  r.name as role_name,
  r.account_id as role_account_id,
  u.account_id as user_account_id
FROM users u
JOIN user_roles ur ON u.id = ur.user_id
JOIN roles r ON ur.role_id = r.id
WHERE u.id = 'da581a7c-41fa-4925-a273-3023143b863f';
