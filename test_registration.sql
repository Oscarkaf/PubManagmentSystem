-- Test User Registration - Verify users are saved to database
-- Run these queries in phpMyAdmin after testing registration

-- 1. Check total number of users (should increase after registration)
SELECT COUNT(*) as total_users FROM users;

-- 2. List all users with their details
SELECT id, name, email, role, LENGTH(password) as password_hash_length
FROM users
ORDER BY id DESC; -- Newest users first

-- 3. Check if a specific email exists (replace 'test@example.com' with actual email)
SELECT id, name, email, role
FROM users
WHERE email = 'test@example.com';

-- 4. Verify password hashing (should be 64 characters for SHA-256)
SELECT email, LENGTH(password) as hash_length, password
FROM users
WHERE LENGTH(password) != 64; -- Should return no rows if all passwords are properly hashed

-- 5. Check for duplicate emails (should be unique)
SELECT email, COUNT(*) as count
FROM users
GROUP BY email
HAVING COUNT(*) > 1; -- Should return no rows

-- 6. Recent registrations (check by ID - higher IDs are more recent)
SELECT id, name, email, role
FROM users
WHERE id > (SELECT MAX(id) - 5 FROM users) -- Last 5 users
ORDER BY id DESC;

-- SUCCESS INDICATORS:
-- ✓ User count increases after registration
-- ✓ New user appears in user list
-- ✓ Password is 64 characters (SHA-256 hash)
-- ✓ No duplicate emails
-- ✓ User can login with registered credentials