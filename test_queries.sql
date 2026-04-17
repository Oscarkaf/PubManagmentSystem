-- Quick Test Queries for PubManagementSystem Database
-- Use these queries to verify your database setup is working correctly

-- 1. Check if all tables exist
SHOW TABLES IN PubManagementSystem;

-- 2. Verify table structures
DESCRIBE PubManagementSystem.users;
DESCRIBE PubManagementSystem.drinks;
DESCRIBE PubManagementSystem.orders;
DESCRIBE PubManagementSystem.order_items;

-- 3. Check sample data was inserted
SELECT COUNT(*) as user_count FROM PubManagementSystem.users;
SELECT COUNT(*) as drink_count FROM PubManagementSystem.drinks;
SELECT * FROM PubManagementSystem.users;
SELECT * FROM PubManagementSystem.drinks;

-- 4. Test foreign key relationships
SELECT * FROM PubManagementSystem.orders WHERE user_id NOT IN (SELECT id FROM PubManagementSystem.users);
SELECT * FROM PubManagementSystem.order_items WHERE order_id NOT IN (SELECT id FROM PubManagementSystem.orders);
SELECT * FROM PubManagementSystem.order_items WHERE drink_id NOT IN (SELECT id FROM PubManagementSystem.drinks);

-- 5. Test a join query (order summary)
SELECT 
    o.id as order_id,
    u.email,
    o.total_amount,
    o.date,
    COUNT(oi.id) as items_count
FROM PubManagementSystem.orders o
JOIN PubManagementSystem.users u ON o.user_id = u.id
LEFT JOIN PubManagementSystem.order_items oi ON o.id = oi.order_id
GROUP BY o.id, u.email, o.total_amount, o.date;

-- 6. Check indexes
SHOW INDEXES FROM PubManagementSystem.users;
SHOW INDEXES FROM PubManagementSystem.drinks;
SHOW INDEXES FROM PubManagementSystem.orders;
SHOW INDEXES FROM PubManagementSystem.order_items;

-- 7. Check character set and collation
SELECT TABLE_NAME, CHARACTER_SET_NAME, COLLATION_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'PubManagementSystem';

-- 8. Test adding a new user (test without committing if using transaction)
-- INSERT INTO PubManagementSystem.users (name, email, password, role) 
-- VALUES ('Test User', 'test@test.com', SHA2('password123', 256), 'user');

-- 9. Verify passwords were hashed (should be 64 characters for SHA-256)
SELECT email, LENGTH(password) as password_length FROM PubManagementSystem.users;

-- 10. List all drinks sorted by price
SELECT id, name, category, price, stock FROM PubManagementSystem.drinks ORDER BY price DESC;

-- 11. Check for low stock items
SELECT id, name, category, stock FROM PubManagementSystem.drinks WHERE stock < 20 ORDER BY stock ASC;

-- 12. Database status
SELECT DATABASE() as current_database;
SELECT VERSION() as mysql_version;
SHOW STATUS WHERE variable_name IN ('Threads_connected', 'Questions', 'Uptime');
