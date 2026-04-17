# PubManagementSystem Database Setup Guide

## Prerequisites
- MySQL Server (version 5.7 or later recommended)
- XAMPP or similar local database management tool
- Database client (phpMyAdmin, MySQL Workbench, or command line)

## Database Configuration

The application is configured to connect to:
- **Database Name**: `PubManagementSystem`
- **Host**: `localhost:3306`
- **User**: `root` (default)
- **Password**: (empty by default in XAMPP)
- **Driver**: MySQL Connector/J (Jakarta/JDBC)

These can be overridden via environment variables:
- `PUB_DB_URL` - Full JDBC URL
- `PUB_DB_USER` - Database user
- `PUB_DB_PASSWORD` - Database password

## Setting Up the Database

### Option 1: Using phpMyAdmin (Recommended for XAMPP)

1. Open phpMyAdmin at `http://localhost/phpmyadmin`
2. Create a new database named `PubManagementSystem`
3. Select the database
4. Go to the **SQL** tab
5. Open the `database_init.sql` file from this project and copy all the SQL
6. Paste into the SQL tab and execute

### Option 2: Using MySQL Command Line

```bash
# Connect to MySQL
mysql -u root

# Run the initialization script
mysql -u root PubManagementSystem < /path/to/database_init.sql
```

### Option 3: Create Tables Manually in phpMyAdmin

If you prefer to create tables manually, use the schema below:

#### Users Table
```sql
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
```

#### Drinks Table
```sql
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
```

#### Orders Table
```sql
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
```

#### Order Items Table
```sql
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
```

## Sample Data

The initialization script includes sample data:

### Users (for testing login)
| Email | Password | Role |
|-------|----------|------|
| admin@example.com | (SHA256 hash) | admin |
| john@example.com | (SHA256 hash) | user |
| jane@example.com | (SHA256 hash) | user |

**Note**: All sample passwords are hashed with SHA-256. The password for testing is empty/blank when hashed.

### Sample Drinks
- Coca Cola (Soft Drink) - $2.50, Stock: 100
- Pepsi (Soft Drink) - $2.50, Stock: 95
- Heineken (Beer) - $5.00, Stock: 50
- Corona (Beer) - $5.50, Stock: 45
- Orange Juice (Juice) - $3.00, Stock: 60
- Apple Juice (Juice) - $3.00, Stock: 55
- Espresso (Coffee) - $2.00, Stock: 80
- Cappuccino (Coffee) - $3.50, Stock: 70

## Verifying the Setup

After running the initialization script, verify all tables were created:

```sql
SHOW TABLES;
```

You should see:
- orders
- order_items
- drinks
- users

## Application Flow

1. **Login** → `/login` endpoint → Authenticates user via `UserService`
2. **Register** → `/register` endpoint → Creates new user in database
3. **Dashboard** → Protected page showing user/admin functions
4. **Manage Drinks** → CRUD operations on drinks table
5. **Create Orders** → Creates orders with order_items and updates drink stock

## Troubleshooting

### Connection Issues
- **Error**: "Failed to obtain database connection"
  - Verify MySQL is running
  - Check `DBConfig.java` connection URL and credentials
  - Ensure database `PubManagementSystem` exists

### Table Not Found
- **Error**: "Table 'pubmanagmentsystem.users' doesn't exist"
  - Run the `database_init.sql` script
  - Check database name is correct (case-sensitive on Linux/Mac)

### Permission Denied
- Ensure MySQL user `root` has sufficient privileges
- Try using a different user or reset MySQL permissions

### Character Encoding Issues
- All tables use UTF-8MB4 for proper internationalization
- If issues arise, check MySQL server character set: `SHOW VARIABLES LIKE 'character%';`

## Resetting the Database

To start fresh, run:

```sql
DROP DATABASE PubManagementSystem;
CREATE DATABASE PubManagementSystem;
-- Then run database_init.sql again
```

## Additional Notes

- **Password Hashing**: The application uses SHA-256 for password hashing (see `UserService.hashPassword()`)
- **Foreign Keys**: The database enforces referential integrity via foreign keys with CASCADE delete
- **Transactions**: Order creation uses transactions to ensure data consistency
- **Indexes**: Key columns are indexed for better query performance
