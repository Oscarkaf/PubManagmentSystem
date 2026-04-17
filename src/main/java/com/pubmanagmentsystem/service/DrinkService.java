package com.pubmanagmentsystem.service;

import com.pubmanagmentsystem.config.DBConfig;
import com.pubmanagmentsystem.model.Drink;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Service responsible for drink-related database operations.
 * Uses PreparedStatement for all SQL interactions.
 */
public class DrinkService {

    private static final Logger LOGGER = Logger.getLogger(DrinkService.class.getName());

    private static final String INSERT_DRINK_SQL = "INSERT INTO drinks (name, category, price, stock) VALUES (?, ?, ?, ?)";
    private static final String SELECT_ALL_SQL = "SELECT id, name, category, price, stock FROM drinks";
    private static final String SELECT_BY_ID_SQL = "SELECT id, name, category, price, stock FROM drinks WHERE id = ?";
    private static final String UPDATE_DRINK_SQL = "UPDATE drinks SET name = ?, category = ?, price = ?, stock = ? WHERE id = ?";
    private static final String DELETE_DRINK_SQL = "DELETE FROM drinks WHERE id = ?";
    private static final String SEARCH_DRINK_SQL = "SELECT id, name, category, price, stock FROM drinks WHERE name LIKE ? OR category LIKE ?";

    public boolean addDrink(Drink drink) {
        if (drink == null) return false;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_DRINK_SQL)) {
            ps.setString(1, drink.getName());
            ps.setString(2, drink.getCategory());
            ps.setDouble(3, drink.getPrice());
            ps.setInt(4, drink.getStock());

            int updated = ps.executeUpdate();
            return updated == 1;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to add drink", e);
            return false;
        }
    }

    public List<Drink> getAllDrinks() {
        List<Drink> drinks = new ArrayList<>();
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ALL_SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Drink d = mapResultSetToDrink(rs);
                drinks.add(d);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch drinks", e);
        }
        return drinks;
    }

    public Drink getDrinkById(int id) {
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_BY_ID_SQL)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToDrink(rs);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch drink by id", e);
        }
        return null;
    }

    public boolean updateDrink(Drink drink) {
        if (drink == null) return false;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(UPDATE_DRINK_SQL)) {
            ps.setString(1, drink.getName());
            ps.setString(2, drink.getCategory());
            ps.setDouble(3, drink.getPrice());
            ps.setInt(4, drink.getStock());
            ps.setInt(5, drink.getId());

            int updated = ps.executeUpdate();
            return updated == 1;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to update drink", e);
            return false;
        }
    }

    public boolean deleteDrink(int id) {
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(DELETE_DRINK_SQL)) {
            ps.setInt(1, id);
            int updated = ps.executeUpdate();
            return updated == 1;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to delete drink", e);
            return false;
        }
    }

    public List<Drink> searchDrink(String query) {
        List<Drink> drinks = new ArrayList<>();
        if (query == null) return drinks;
        String like = "%" + query.trim() + "%";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SEARCH_DRINK_SQL)) {
            ps.setString(1, like);
            ps.setString(2, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    drinks.add(mapResultSetToDrink(rs));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to search drinks", e);
        }
        return drinks;
    }

    private Drink mapResultSetToDrink(ResultSet rs) throws SQLException {
        Drink d = new Drink();
        d.setId(rs.getInt("id"));
        d.setName(rs.getString("name"));
        d.setCategory(rs.getString("category"));
        d.setPrice(rs.getDouble("price"));
        d.setStock(rs.getInt("stock"));
        return d;
    }
}
