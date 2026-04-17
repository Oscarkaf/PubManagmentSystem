-- PubManagementSystem Database Initialization Script
-- Run this script in your MySQL database to set up the required tables

-- Drop existing tables (if they exist) to start fresh
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS drinks;
DROP TABLE IF EXISTS users;

-- Create users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'user',
    CHARSET=utf8mb4,
    COLLATE=utf8mb4_general_ci,
    INDEX idx_email (email)
);

-- Create drinks table
CREATE TABLE drinks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    CHARSET=utf8mb4,
    COLLATE=utf8mb4_general_ci,
    INDEX idx_category (category)
);

-- Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    date DATE NOT NULL,
    CHARSET=utf8mb4,
    COLLATE=utf8mb4_general_ci,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_date (date)
);

-- Create order_items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    drink_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    CHARSET=utf8mb4,
    COLLATE=utf8mb4_general_ci,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (drink_id) REFERENCES drinks(id) ON DELETE CASCADE,
    INDEX idx_order_id (order_id),
    INDEX idx_drink_id (drink_id)
);

-- Insert sample data for testing
INSERT INTO users (name, email, password, role) VALUES 
('Admin User', 'admin@example.com', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 'admin'),
('John Doe', 'john@example.com', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 'user'),
('Jane Smith', 'jane@example.com', 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855', 'user');

INSERT INTO drinks (name, category, price, stock) VALUES 
('Coca Cola', 'Soft Drink', 2.50, 100),
('Pepsi', 'Soft Drink', 2.50, 95),
('Heineken', 'Beer', 5.00, 50),
('Corona', 'Beer', 5.50, 45),
('Orange Juice', 'Juice', 3.00, 60),
('Apple Juice', 'Juice', 3.00, 55),
('Espresso', 'Coffee', 2.00, 80),
('Cappuccino', 'Coffee', 3.50, 70);
