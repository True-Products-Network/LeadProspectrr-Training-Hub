-- Check which user record is linked to auth and has roles
SELECT 
  u.id as user_id, 
  u.email, 
  u.account_id,
  u.created_at as user_created,
  auth_u.id as auth_id,
  auth_u.email as auth_email,
  auth_u.created_at as auth_created,
  ur.role_id,
  r.name as role_name,
  r.permission_keys
FROM users u
LEFT JOIN auth.users auth_u ON u.id = auth_u.id
LEFT JOIN user_roles ur ON u.id = ur.user_id
LEFT JOIN roles r ON ur.role_id = r.id
WHERE u.email = 'nigel@trueproductsnetwork.com';
