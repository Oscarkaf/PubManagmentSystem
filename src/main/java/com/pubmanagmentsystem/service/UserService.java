package com.pubmanagmentsystem.service;

import com.pubmanagmentsystem.config.DBConfig;
import com.pubmanagmentsystem.model.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserService {

    // REGISTER USER
    public boolean registerUser(User user) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getRole());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // LOGIN (MAIN METHOD)
    public User login(String email, String password) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                return user;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // 🔥 FIX FOR YOUR ERROR (DO NOT REMOVE)
    public User loginUser(String email, String password) {
        return login(email, password);
    }

    // GET ALL EMPLOYEES
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {
            String sql = "SELECT * FROM users WHERE role='employee'";
            PreparedStatement ps = conn.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                users.add(user);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return users;
    }

    // DELETE USER
    public boolean deleteUser(int id) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "DELETE FROM users WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}