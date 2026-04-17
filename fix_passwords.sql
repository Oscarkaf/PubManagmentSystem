-- Fix sample user passwords with proper SHA-256 hashes
-- The UserService expects SHA-256 hashed passwords
-- Hash of empty string: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855

UPDATE users SET password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855'
WHERE email IN ('admin@example.com', 'john@example.com', 'jane@example.com');

-- Verify the update worked
SELECT email, password, LENGTH(password) as hash_length FROM users;