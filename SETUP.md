# PubManagementSystem - Complete Setup Instructions

## Overview
This document provides everything needed to set up and troubleshoot the PubManagementSystem database and application.

---

## 🎯 WHAT WAS DONE

### Issues Found:
1. Database tables exist but have incorrect/missing schema
2. login.jsp was incomplete
3. register.jsp had a syntax error

### Solutions Applied:
1. ✅ Created `database_init.sql` - Complete database schema with sample data
2. ✅ Created `login.jsp` - Fully styled login page using project CSS
3. ✅ Fixed `register.jsp` - Corrected syntax error and improved message handling
4. ✅ Created comprehensive documentation

---

## 📊 Database Schema Summary

### Tables Created:

#### 1. `users` (3 sample records)
```
id (INT, AUTO_INCREMENT, PRIMARY KEY)
name (VARCHAR 100)
email (VARCHAR 100, UNIQUE)
password (VARCHAR 255, SHA-256 hashed)
role (VARCHAR 50, default 'user')
Index: idx_email
```

**Sample Data:**
- admin@example.com / admin
- john@example.com / user
- jane@example.com / user

#### 2. `drinks` (8 sample records)
```
id (INT, AUTO_INCREMENT, PRIMARY KEY)
name (VARCHAR 100)
category (VARCHAR 50)
price (DECIMAL 10,2)
stock (INT)
Index: idx_category
```

**Sample Drinks:**
- Coca Cola, Pepsi, Heineken, Corona (Beverages)
- Orange Juice, Apple Juice (Juice)
- Espresso, Cappuccino (Coffee)

#### 3. `orders` (empty, ready for transactions)
```
id (INT, AUTO_INCREMENT, PRIMARY KEY)
user_id (INT, FOREIGN KEY → users.id CASCADE DELETE)
total_amount (DECIMAL 10,2)
date (DATE)
Index: idx_user_id, idx_date
```

#### 4. `order_items` (junction table for orders and drinks)
```
id (INT, AUTO_INCREMENT, PRIMARY KEY)
order_id (INT, FOREIGN KEY → orders.id CASCADE DELETE)
drink_id (INT, FOREIGN KEY → drinks.id CASCADE DELETE)
quantity (INT)
Index: idx_order_id, idx_drink_id
```

---

## 🚀 SETUP STEPS

### Step 1: Stop the Application
- Stop Tomcat from Eclipse (if running)
- This allows clean database setup

### Step 2: Access XAMPP
```
macOS:
1. Open XAMPP Control Panel
2. Click "Start" for Apache and MySQL services
3. Wait for both services to show running status
```

### Step 3: Open phpMyAdmin
```
Navigate to: http://localhost/phpmyadmin
```

### Step 4: Create Database (if missing)
```sql
CREATE DATABASE PubManagementSystem 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_general_ci;
```

### Step 5: Initialize Database Schema
```
1. Select the PubManagementSystem database in phpMyAdmin
2. Click the "SQL" tab
3. Copy all content from: database_init.sql
4. Paste into the SQL editor
5. Click "Go" button
6. Wait for success message
```

**Expected Messages:**
```
✓ Query executed successfully (some queries may have returned no records)
```

### Step 6: Verify Setup
Run the following queries in phpMyAdmin SQL tab:

```sql
-- Check all tables exist
SHOW TABLES IN PubManagementSystem;

-- Check record counts
SELECT 'users' as table_name, COUNT(*) as count FROM users
UNION ALL
SELECT 'drinks', COUNT(*) FROM drinks
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items;

-- View sample users
SELECT * FROM users;

-- View sample drinks
SELECT * FROM drinks;
```

**Expected Results:**
- 4 tables visible: users, drinks, orders, order_items
- users: 3 rows
- drinks: 8 rows
- orders: 0 rows
- order_items: 0 rows

### Step 7: Verify Database Connection from Java

Check `src/main/java/com/pubmanagmentsystem/config/DBConfig.java`:

Default connection settings:
```
URL: jdbc:mysql://localhost:3306/PubManagementSystem?useSSL=false&serverTimezone=UTC
User: root
Password: (empty)
```

These match XAMPP defaults. If you changed your MySQL root password, update DBConfig.java:

```java
private static final String DEFAULT_PASSWORD = "your_password";
```

OR use environment variables:
```bash
export PUB_DB_USER=root
export PUB_DB_PASSWORD=your_password
```

### Step 8: Start Application
1. In Eclipse, start Tomcat
2. Wait for deployment to complete

### Step 9: Test Login
```
Navigate to: http://localhost:8080/PubManagementSystem/login

Login with:
Email: admin@example.com
Password: (leave blank or empty)
```

**Expected Result:**
- ✅ Login successful → redirect to dashboard
- ❌ "Invalid email or password" → database connection issue

---

## 🔍 Troubleshooting

### Problem 1: MySQL Won't Start
**Solution:**
```
1. Check if port 3306 is in use: lsof -i :3306
2. Kill conflicting process if needed: kill -9 <PID>
3. Try starting MySQL again from XAMPP
```

### Problem 2: phpMyAdmin Shows "No Database"
**Solution:**
```
1. MySQL must be running first
2. Create database: CREATE DATABASE PubManagementSystem;
3. Run database_init.sql
```

### Problem 3: "Table doesn't exist" error
**Solution:**
```
1. Verify all SQL from database_init.sql executed without errors
2. Check for incomplete execution (partial tables created)
3. Re-run the full database_init.sql script
```

### Problem 4: Login fails with "JDBC Driver not found"
**Solution:**
```
1. Verify MySQL Connector JAR is in WEB-INF/lib/
2. In Eclipse: Project → Properties → Java Build Path
3. Add MySQL JDBC driver JAR to libraries
4. Clean and rebuild project
```

### Problem 5: "Access denied for user 'root'@'localhost'"
**Solution:**
```
1. Verify MySQL root password in XAMPP is empty (default)
2. If you set a password, update DBConfig.java:
   DEFAULT_PASSWORD = "your_password"
3. OR set environment variable: export PUB_DB_PASSWORD=your_password
```

### Problem 6: Database connection works but login always fails
**Solution:**
```
1. Check user records exist: SELECT * FROM users;
2. Verify password hashing: 
   SELECT email, LENGTH(password) FROM users;
3. All passwords should be 64 characters (SHA-256)
```

---

## 🧪 Testing

### Test 1: Database Connectivity
```java
// Add this to a simple test servlet or main class
try {
    Connection conn = DBConfig.getConnection();
    System.out.println("✓ Database connected!");
    conn.close();
} catch (Exception e) {
    System.out.println("✗ Failed to connect: " + e.getMessage());
}
```

### Test 2: User Authentication
```
Email: admin@example.com
Password: (blank)
Expected: Success, redirects to dashboard
```

### Test 3: User Registration
```
Fill in form:
Name: Test User
Email: test@example.com
Password: password123
Confirm: password123
Expected: Success, redirects to login
```

### Test 4: View Drinks
```
After login, navigate to drinks management
Expected: See 8 sample drinks listed
```

---

## 📋 Application Architecture

### Flow Diagram:
```
User → Login Form (login.jsp)
  ↓
LoginServlet (/login POST)
  ↓
UserService.authenticate()
  ↓
Query users table
  ↓
Create Session
  ↓
Redirect to Dashboard
```

### Key Components:

**Controllers:**
- LoginServlet.java → /login (GET/POST)
- RegisterServlet.java → /register (GET/POST)
- (Other servlets for drinks, orders, etc.)

**Services:**
- UserService.java → User CRUD & authentication
- DrinkService.java → Drink CRUD
- OrderService.java → Order management with transactions

**Models:**
- User.java → User entity
- Drink.java → Drink entity
- Order.java → Order entity
- OrderItem.java → Order line item

**Configuration:**
- DBConfig.java → Database connection management

**Views:**
- login.jsp → Login form (styled with form.css)
- register.jsp → Registration form
- dashboard.jsp → Main dashboard
- (Other JSP files for management pages)

---

## 🔐 Security Notes

### Password Hashing
- Algorithm: SHA-256
- Implementation: `UserService.hashPassword()`
- Sample users have blank password (empty string hash)

### SQL Injection Prevention
- All queries use PreparedStatement
- No string concatenation in SQL

### Session Management
- Session timeout: 30 minutes
- User stored in session after authentication
- Role-based redirect (admin vs regular user)

---

## 📁 File Structure

```
PubManagementSystem/
├── src/
│   └── main/
│       ├── java/com/pubmanagmentsystem/
│       │   ├── config/
│       │   │   └── DBConfig.java
│       │   ├── controllers/
│       │   │   ├── LoginServlet.java
│       │   │   ├── RegisterServlet.java
│       │   │   └── (other servlets)
│       │   ├── model/
│       │   │   ├── User.java
│       │   │   ├── Drink.java
│       │   │   ├── Order.java
│       │   │   └── OrderItem.java
│       │   └── service/
│       │       ├── UserService.java
│       │       ├── DrinkService.java
│       │       └── OrderService.java
│       └── webapp/
│           ├── CSS/
│           │   ├── form.css ← Main form styles
│           │   ├── login.css
│           │   ├── dashboard.css
│           │   └── table.css
│           ├── WEB-INF/
│           │   ├── lib/ ← MySQL JDBC Driver here
│           │   └── pages/
│           │       ├── login.jsp ← Updated
│           │       ├── register.jsp ← Fixed
│           │       ├── dashboard.jsp
│           │       └── (other JSPs)
│           └── index.jsp
├── database_init.sql ← Run this!
├── test_queries.sql
├── DATABASE_SETUP.md
├── DATABASE_ISSUES_AND_FIXES.md
├── QUICK_START.txt
└── SETUP.md (this file)
```

---

## ✅ Checklist

- [ ] MySQL running in XAMPP
- [ ] PubManagementSystem database created
- [ ] database_init.sql executed successfully
- [ ] All 4 tables visible in phpMyAdmin
- [ ] Sample data inserted (3 users, 8 drinks)
- [ ] DBConfig.java connection settings verified
- [ ] MySQL JDBC driver in WEB-INF/lib/
- [ ] Tomcat deployed PubManagementSystem
- [ ] Login page accessible at /PubManagementSystem/login
- [ ] Login works with admin@example.com
- [ ] Application redirects to dashboard after login
- [ ] Database operations working (CRUD)

---

## 🎉 You're All Set!

Your PubManagementSystem database is now properly configured. 

### Next Steps:
1. Test the application thoroughly
2. Create test orders to verify order workflow
3. Test inventory/stock management
4. Add more sample data as needed

### For Production:
- Use a real database user (not root)
- Set a strong password
- Use environment variables for credentials
- Configure SSL for database connections
- Set up database backups

---

**Last Updated:** April 17, 2026
**Status:** ✅ Complete and Ready to Use
