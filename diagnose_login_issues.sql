-- Complete Database Diagnostic - Run this in phpMyAdmin
-- This will help identify login/registration issues

-- 1. Check all users and their password hashes
SELECT 
    id,
    name,
    email,
    role,
    LENGTH(password) as hash_length,
    SUBSTRING(password, 1, 20) as hash_preview
FROM users
ORDER BY id DESC;

-- 2. Check if specific test users exist
SELECT * FROM users WHERE email = 'admin@example.com';
SELECT * FROM users WHERE email = 'john@example.com';
SELECT * FROM users WHERE email = 'jane@example.com';

-- 3. Verify sample user password hash (should be 64 chars)
-- This is the SHA-256 hash of empty string:
SELECT 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855' as empty_password_hash;

-- 4. Find users with incorrect password length
SELECT id, email, role, LENGTH(password) as hash_length
FROM users
WHERE LENGTH(password) NOT IN (64, 255); -- 64 for SHA-256, 255 for other hashes

-- 5. Find placeholder passwords that weren't hashed
SELECT id, email, password
FROM users
WHERE password IN ('hashed_password', 'password', 'test', '123456', 'mypassword', '');

-- 6. Check for duplicate emails (should be unique)
SELECT email, COUNT(*) as count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- 7. Total user count
SELECT COUNT(*) as total_users FROM users;

-- 8. Check all table structures
DESCRIBE users;

-- SUCCESS INDICATORS:
-- ✓ All passwords are 64 characters (SHA-256 hashes)
-- ✓ No plaintext passwords
-- ✓ No duplicate emails
-- ✓ Users table has: id, name, email, password, role columns
-- ✓ Sample users exist if they were created
-- ✓ New registered users appear in list