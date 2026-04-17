-- MASTER DIAGNOSTIC & RESET SCRIPT
-- Run this ENTIRE script in phpMyAdmin to fix all login/registration issues

-- ============================================
-- PART 1: CHECK CURRENT STATE
-- ============================================

-- Check users table structure
DESCRIBE users;

-- List all current users
SELECT 'CURRENT USERS:' as section;
SELECT id, name, email, role, LENGTH(password) as hash_len FROM users ORDER BY id;

-- Count total users
SELECT COUNT(*) as total_users FROM users;

-- ============================================
-- PART 2: VERIFY PASSWORD HASHING
-- ============================================

-- Show what empty password hash should be
SELECT 'CORRECT SHA-256 EMPTY HASH:' as info;
SELECT 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855' as correct_hash;

-- Check if any user has incorrect password format
SELECT 'USERS WITH WRONG PASSWORD FORMAT:' as section;
SELECT id, email, password FROM users WHERE LENGTH(password) != 64;

-- ============================================
-- PART 3: RESET ALL SAMPLE USERS
-- ============================================

UPDATE users SET password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', role = 'admin' WHERE email = 'admin@example.com';
UPDATE users SET password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', role = 'user' WHERE email = 'john@example.com';
UPDATE users SET password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', role = 'user' WHERE email = 'jane@example.com';

-- ============================================
-- PART 4: CREATE SAMPLE USERS IF MISSING
-- ============================================

-- Insert sample users if they don't exist
INSERT IGNORE INTO users (id, name, email, password, role) VALUES 
(1, 'Admin User', 'admin@example.com', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 'admin'),
(2, 'John Doe', 'john@example.com', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 'user'),
(3, 'Jane Smith', 'jane@example.com', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 'user');

-- ============================================
-- PART 5: FINAL VERIFICATION
-- ============================================

SELECT 'AFTER RESET - ALL USERS:' as section;
SELECT id, name, email, role, LENGTH(password) as hash_len, SUBSTRING(password,1,10) as preview FROM users ORDER BY id;

SELECT 'PASSWORD HASH VERIFICATION:' as section;
SELECT email, 
       (password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855') as is_correct_hash
FROM users;

-- ============================================
-- PART 6: TEST QUERIES
-- ============================================

SELECT 'TEST: Can admin login?' as test;
SELECT id, name, email, role FROM users 
WHERE email = 'admin@example.com' 
AND password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';

SELECT 'TEST: Can john login?' as test;
SELECT id, name, email, role FROM users 
WHERE email = 'john@example.com' 
AND password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';