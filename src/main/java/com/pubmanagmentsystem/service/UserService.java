package com.pubmanagmentsystem.service;

import com.pubmanagmentsystem.config.DBConfig;
import com.pubmanagmentsystem.model.User;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Service responsible for user-related database operations.
 * All SQL interactions use PreparedStatement to prevent injection.
 */
public class UserService {

    private static final Logger LOGGER = Logger.getLogger(UserService.class.getName());

    private static final String INSERT_USER_SQL = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)";
    private static final String SELECT_BY_EMAIL_SQL = "SELECT id, name, email, password, role FROM users WHERE email = ?";
    private static final String SELECT_BY_ID_SQL = "SELECT id, name, email, password, role FROM users WHERE id = ?";
    private static final String SELECT_ALL_SQL = "SELECT id, name, email, role FROM users";
    private static final String UPDATE_USER_SQL = "UPDATE users SET name = ?, email = ?, password = ?, role = ? WHERE id = ?";

    public boolean registerUser(User user) {
        if (user == null) return false;

        // ensure email is unique
        try {
            if (getUserByEmail(user.getEmail()) != null) {
                return false; // email already exists
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error checking existing user", e);
            return false;
        }

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_USER_SQL)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, hashPassword(user.getPassword()));
            ps.setString(4, user.getRole() != null ? user.getRole() : "user");

            int updated = ps.executeUpdate();
            return updated == 1;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to register user", e);
            return false;
        }
    }

    /**
     * Login method named to match common controller naming.
     * Delegates to {@link #authenticate(String, String)} which contains the implementation.
     *
     * @param email user's email
     * @param password user's password
     * @return User without password on success, otherwise null
     */
    public User loginUser(String email, String password) {
        return authenticate(email, password);
    }

    public User authenticate(String email, String password) {
        if (email == null) return null;
        
        // Handle null password - convert to empty string
        if (password == null) {
            password = "";
        }

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_BY_EMAIL_SQL)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String storedHash = rs.getString("password");
                    String submittedHash = hashPassword(password);
                    
                    LOGGER.info("Authentication attempt - Email: " + email + ", Hash match: " + (storedHash != null && storedHash.equals(submittedHash)));
                    
                    if (storedHash != null && storedHash.equals(submittedHash)) {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setName(rs.getString("name"));
                        user.setEmail(rs.getString("email"));
                        user.setRole(rs.getString("role"));
                        user.setPassword(null); // do not expose password
                        LOGGER.info("Authentication successful for: " + email);
                        return user;
                    } else {
                        LOGGER.warning("Password hash mismatch for: " + email);
                    }
                } else {
                    LOGGER.warning("User not found: " + email);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Authentication failed for email: " + email, e);
        }
        return null;
    }

    public User getUserByEmail(String email) {
        if (email == null) return null;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_BY_EMAIL_SQL)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setRole(rs.getString("role"));
                    return user;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch user by email", e);
        }
        return null;
    }

    public User getUserById(int id) {
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_BY_ID_SQL)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(null);
                    user.setRole(rs.getString("role"));
                    return user;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch user by id", e);
        }
        return null;
    }

    public boolean updateUser(User user) {
        if (user == null) return false;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(UPDATE_USER_SQL)) {
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword() != null ? hashPassword(user.getPassword()) : null);
            ps.setString(4, user.getRole());
            ps.setInt(5, user.getId());

            int updated = ps.executeUpdate();
            return updated == 1;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to update user", e);
            return false;
        }
    }

    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ALL_SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                users.add(user);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to list users", e);
        }
        return users;
    }

    private String hashPassword(String password) {
        if (password == null) return null;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashed = md.digest(password.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : hashed) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            LOGGER.log(Level.SEVERE, "SHA-256 algorithm not available", e);
            return password; // fallback: return raw (not ideal)
        }
    }
}
