package com.pubmanagmentsystem.service;

import com.pubmanagmentsystem.config.DBConfig;
import com.pubmanagmentsystem.model.Drink;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DrinkService {

    public List<Drink> getAllDrinks() {
        List<Drink> drinks = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {
            String sql = "SELECT * FROM drinks";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Drink d = new Drink();
                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setPrice(rs.getDouble("price"));
                d.setStock(rs.getInt("stock"));
                drinks.add(d);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return drinks;
    }

    public Drink getDrinkById(int id) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "SELECT * FROM drinks WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Drink d = new Drink();
                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setPrice(rs.getDouble("price"));
                d.setStock(rs.getInt("stock"));
                return d;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    public List<Drink> searchDrinks(String keyword) {
        List<Drink> drinks = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {
            String sql = "SELECT * FROM drinks WHERE name LIKE ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Drink d = new Drink();
                d.setId(rs.getInt("id"));
                d.setName(rs.getString("name"));
                d.setPrice(rs.getDouble("price"));
                d.setStock(rs.getInt("stock"));
                drinks.add(d);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return drinks;
    }

    public boolean addDrink(Drink drink) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "INSERT INTO drinks (name, price, stock) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, drink.getName());
            ps.setDouble(2, drink.getPrice());
            ps.setInt(3, drink.getStock());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateDrink(Drink drink) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "UPDATE drinks SET name=?, price=?, stock=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, drink.getName());
            ps.setDouble(2, drink.getPrice());
            ps.setInt(3, drink.getStock());
            ps.setInt(4, drink.getId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateStock(int id, int stock) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "UPDATE drinks SET stock=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, stock);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteDrink(int id) {
        try (Connection conn = DBConfig.getConnection()) {
            String sql = "DELETE FROM drinks WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}