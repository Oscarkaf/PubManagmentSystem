package com.pubmanagmentsystem.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Centralized database configuration and connection utility.
 *
 * Connects to MySQL database `pub_management` using DriverManager.
 * It reads connection details from environment variables when available:
 * - PUB_DB_URL
 * - PUB_DB_USER
 * - PUB_DB_PASSWORD
 *
 * Otherwise falls back to sensible defaults for local development.
 */
public final class DBConfig {

    private static final Logger LOGGER = Logger.getLogger(DBConfig.class.getName());

    // Default values - can be overridden by environment variables
    private static final String DEFAULT_URL = "jdbc:mysql://localhost:3306/PubManagmentSystem?useSSL=false&serverTimezone=UTC";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASSWORD = "";

    private DBConfig() {
        // utility class
    }

    /**
     * Get a new JDBC Connection. Caller is responsible for closing the connection.
     *
     * @return a new Connection to the database
     * @throws SQLException if a database access error occurs
     */
    public static Connection getConnection() throws SQLException {
        try {
            // Ensure MySQL driver is available
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            LOGGER.log(Level.SEVERE, "MySQL JDBC Driver not found. Make sure the connector/J is on the classpath.", e);
            throw new SQLException("JDBC Driver not found", e);
        }

        String url = System.getenv().getOrDefault("PUB_DB_URL", DEFAULT_URL);
        String user = System.getenv().getOrDefault("PUB_DB_USER", DEFAULT_USER);
        String password = System.getenv().getOrDefault("PUB_DB_PASSWORD", DEFAULT_PASSWORD);

        try {
            return DriverManager.getConnection(url, user, password);
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to obtain database connection", e);
            throw e;
        }
    }

    /**
     * Quietly close a ResultSet, ignoring SQLExceptions.
     */
    public static void closeQuietly(ResultSet rs) {
        if (rs != null) {
            try {
                rs.close();
            } catch (SQLException ignored) {
                // ignore
            }
        }
    }

    /**
     * Quietly close a Statement, ignoring SQLExceptions.
     */
    public static void closeQuietly(Statement st) {
        if (st != null) {
            try {
                st.close();
            } catch (SQLException ignored) {
                // ignore
            }
        }
    }

    /**
     * Quietly close a PreparedStatement, ignoring SQLExceptions.
     */
    public static void closeQuietly(PreparedStatement ps) {
        if (ps != null) {
            try {
                ps.close();
            } catch (SQLException ignored) {
                // ignore
            }
        }
    }

    /**
     * Quietly close a Connection, ignoring SQLExceptions.
     */
    public static void closeQuietly(Connection conn) {
        if (conn != null) {
            try {
                if (!conn.isClosed()) {
                    conn.close();
                }
            } catch (SQLException ignored) {
                // ignore
            }
        }
    }
}
