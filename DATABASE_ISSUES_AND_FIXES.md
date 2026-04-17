# PubManagementSystem Database Issues - Diagnosis & Solutions

## Issues Identified

Based on your XAMPP phpMyAdmin screenshot, the database tables exist but have critical structural problems:

### Issue #1: Empty Table Structure
**Problem**: All 4 tables show 0 rows, but more critically, they appear to have no column definitions visible.

**Root Cause**: The tables likely exist with empty schemas or missing required columns.

**Solution**: Run the `database_init.sql` script to recreate tables with proper schema.

---

### Issue #2: Schema Mismatch Between Java Code and Database

The Java application expects the following table structures:

#### `users` table requires:
- `id` (INT, PRIMARY KEY, AUTO_INCREMENT)
- `name` (VARCHAR)
- `email` (VARCHAR, UNIQUE)
- `password` (VARCHAR 255, for SHA-256 hashes)
- `role` (VARCHAR, default 'user')

#### `drinks` table requires:
- `id` (INT, PRIMARY KEY, AUTO_INCREMENT)
- `name` (VARCHAR)
- `category` (VARCHAR)
- `price` (DECIMAL)
- `stock` (INT)

#### `orders` table requires:
- `id` (INT, PRIMARY KEY, AUTO_INCREMENT)
- `user_id` (INT, FOREIGN KEY to users)
- `total_amount` (DECIMAL)
- `date` (DATE)

#### `order_items` table requires:
- `id` (INT, PRIMARY KEY, AUTO_INCREMENT)
- `order_id` (INT, FOREIGN KEY to orders)
- `drink_id` (INT, FOREIGN KEY to drinks)
- `quantity` (INT)

---

## Step-by-Step Fix

### Step 1: Access phpMyAdmin
1. Open XAMPP Control Panel
2. Start Apache and MySQL
3. Go to `http://localhost/phpmyadmin`

### Step 2: Run Initialization Script
1. Select the **PubManagementSystem** database
2. Click the **SQL** tab
3. Open `/PubManagementSystem/database_init.sql` and copy all SQL
4. Paste into the SQL editor
5. Click **Go** to execute

**Expected Result**: 
- All tables recreated with proper structure
- Sample data inserted (3 users, 8 drinks)
- Success message displayed

### Step 3: Verify Database Setup
1. Run queries from `test_queries.sql` to verify:
   - All tables exist
   - All columns are present
   - Sample data is inserted
   - Foreign key relationships work
   - Indexes are created

### Step 4: Test Application Login
1. Start Tomcat server
2. Navigate to `http://localhost:8080/PubManagementSystem/login`
3. Try logging in with sample account:
   - **Email**: `admin@example.com`
   - **Password**: (leave empty or enter blank)
4. If login fails, check Tomcat logs for specific errors

---

## Common Issues & Fixes

### Issue: "Table 'pubmanagementsystem.users' doesn't exist"
**Fix**: Run `database_init.sql` to create tables

### Issue: "Column 'email' doesn't have a default value"
**Fix**: This means the email column is not defined. Recreate tables with correct schema.

### Issue: Foreign Key Constraint Error
**Fix**: Ensure parent table (users/drinks) has data before inserting into child tables (orders/order_items)

### Issue: Password authentication fails
**Fix**: The application uses SHA-256 hashing. Sample users have blank password hashes.

### Issue: JDBC Driver not found
**Fix**: Ensure `mysql-connector-java` or `mysql-connector-j` is in your `lib` folder

---

## Application Database Dependencies

### LoginServlet (/login)
- Uses `UserService.authenticate(email, password)`
- Queries `users` table
- Creates session on success

### RegisterServlet (/register)
- Uses `UserService.registerUser(user)`
- Inserts into `users` table
- Validates email uniqueness

### OrderService
- Creates orders with transactions
- Updates drink stock atomically
- Queries `orders`, `order_items`, `drinks` tables

### DrinkService
- CRUD operations on `drinks` table
- Search/filter drinks by category

---

## Configuration

### Application Connection Settings
File: `src/main/java/com/pubmanagmentsystem/config/DBConfig.java`

Default Connection:
- **URL**: `jdbc:mysql://localhost:3306/PubManagementSystem?useSSL=false&serverTimezone=UTC`
- **User**: `root`
- **Password**: (empty)

Can be overridden with environment variables:
```bash
export PUB_DB_URL=jdbc:mysql://localhost:3306/PubManagementSystem
export PUB_DB_USER=root
export PUB_DB_PASSWORD=
```

---

## Performance Optimization

The database includes indexes on:
- `users.email` - For login queries
- `drinks.category` - For filtering/search
- `orders.user_id` - For user's order history
- `orders.date` - For date range queries
- `order_items.order_id` & `order_items.drink_id` - For joins

These significantly improve query performance.

---

## Data Integrity

### Foreign Key Constraints
- **orders.user_id** → **users.id** (CASCADE DELETE)
  - Deleting a user also deletes their orders
- **order_items.order_id** → **orders.id** (CASCADE DELETE)
  - Deleting an order also deletes its items
- **order_items.drink_id** → **drinks.id** (CASCADE DELETE)
  - Deleting a drink removes it from existing orders

### Stock Management
- When an order is created, drink stock is decremented
- The system validates sufficient stock before confirming order
- If insufficient stock, entire order is rolled back

---

## Next Steps

1. **Backup your current database** (if you have important data)
2. **Run database_init.sql** to create proper schema
3. **Run test_queries.sql** to verify everything works
4. **Test the application** login/register flow
5. **Monitor Tomcat logs** for any connection issues

---

## Files Provided

- `database_init.sql` - Complete database schema with sample data
- `test_queries.sql` - Verification queries
- `DATABASE_SETUP.md` - Detailed setup guide
- `login.jsp` - Updated login page using CSS
- `LoginServlet.java` - Login authentication handler

---

## Support

If you encounter issues after following these steps:

1. Check the Tomcat logs (usually in `catalina.out`)
2. Verify MySQL is running
3. Verify JDBC driver is in project classpath
4. Run `test_queries.sql` to check database state
5. Ensure firewall isn't blocking MySQL port (3306)
