-- Complete PubManagementSystem Test Script
-- Run these queries in phpMyAdmin to verify everything is working

-- 1. Check all tables exist and have correct structure
SHOW TABLES IN PubManagementSystem;

-- 2. Verify table schemas
DESCRIBE PubManagementSystem.users;
DESCRIBE PubManagementSystem.drinks;
DESCRIBE PubManagementSystem.orders;
DESCRIBE PubManagementSystem.order_items;

-- 3. Check sample data counts
SELECT
    (SELECT COUNT(*) FROM users) as users_count,
    (SELECT COUNT(*) FROM drinks) as drinks_count,
    (SELECT COUNT(*) FROM orders) as orders_count,
    (SELECT COUNT(*) FROM order_items) as order_items_count;

-- 4. Verify user passwords are properly hashed (should be 64 characters)
SELECT email, LENGTH(password) as password_length, password FROM users;

-- 5. Check sample users
SELECT id, name, email, role FROM users;

-- 6. Check sample drinks
SELECT id, name, category, price, stock FROM drinks ORDER BY category, name;

-- 7. Test foreign key relationships (should return no rows if constraints work)
SELECT 'Orphaned orders' as issue, COUNT(*) as count
FROM orders WHERE user_id NOT IN (SELECT id FROM users)
UNION ALL
SELECT 'Orphaned order_items (order)', COUNT(*)
FROM order_items WHERE order_id NOT IN (SELECT id FROM orders)
UNION ALL
SELECT 'Orphaned order_items (drink)', COUNT(*)
FROM order_items WHERE drink_id NOT IN (SELECT id FROM drinks);

-- 8. Check indexes exist
SHOW INDEXES FROM users;
SHOW INDEXES FROM drinks;
SHOW INDEXES FROM orders;
SHOW INDEXES FROM order_items;

-- 9. Test a typical login query (simulate what UserService does)
SELECT id, name, email, role
FROM users
WHERE email = 'admin@example.com'
AND password = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';

-- 10. Test drink search (simulate what DrinkService does)
SELECT id, name, category, price, stock
FROM drinks
WHERE name LIKE '%cola%' OR category LIKE '%cola%'
ORDER BY name;

-- 11. Check database character set
SELECT
    TABLE_NAME,
    TABLE_COLLATION,
    CHARACTER_SET_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'PubManagementSystem';

-- 12. Test stock management (simulate order creation)
-- This would be done in a transaction in the application
SELECT 'Drinks with low stock (< 20)' as alert, id, name, stock
FROM drinks
WHERE stock < 20
ORDER BY stock ASC;

-- 13. Database connection test (run this to verify basic connectivity)
SELECT
    DATABASE() as current_database,
    USER() as current_user,
    VERSION() as mysql_version,
    NOW() as current_time;

-- SUCCESS INDICATORS:
-- ✓ 4 tables visible
-- ✓ users: 3 rows, drinks: 8 rows, orders: 0, order_items: 0
-- ✓ Passwords are 64 characters (SHA-256)
-- ✓ No orphaned records (foreign key test returns 0s)
-- ✓ Indexes exist on key columns
-- ✓ Login query returns 1 row for admin@example.com
-- ✓ UTF-8 character set
-- ✓ No low stock alerts initially