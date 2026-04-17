-- MASTER FIX - Reset All Sample Users & Fix Authentication
-- Run this entire script in phpMyAdmin to reset everything

-- Step 1: Delete all users except sample users (optional - comment out if you want to keep registered users)
-- DELETE FROM users WHERE id > 3;

-- Step 2: Reset all sample user passwords to proper SHA-256 hash of empty string
UPDATE users SET password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855'
WHERE email IN ('admin@example.com', 'john@example.com', 'jane@example.com');

-- Step 3: Verify all passwords are correct length (64 characters for SHA-256)
SELECT id, email, role, LENGTH(password) as hash_length, password
FROM users
ORDER BY id;

-- Step 4: Test query - manually verify admin user can authenticate
SELECT id, name, email, role
FROM users
WHERE email = 'admin@example.com'
AND password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';

-- SUCCESS: If you see admin user in result above, the hash is correct!

-- Step 5: Create a test query to show what the app should authenticate
SELECT 
    'admin@example.com' as test_email,
    SHA2('', 256) as sha256_of_empty_string,
    'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855' as expected_hash,
    CASE 
        WHEN SHA2('', 256) = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855' 
        THEN 'MATCH - Hash is correct!' 
        ELSE 'MISMATCH - Something is wrong'
    END as result;