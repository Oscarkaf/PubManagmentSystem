package com.pubmanagmentsystem.service;

import com.pubmanagmentsystem.config.DBConfig;
import com.pubmanagmentsystem.model.Order;
import com.pubmanagmentsystem.model.OrderItem;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Service responsible for order-related database operations.
 * All SQL is executed here using PreparedStatement and transactions where needed.
 */
public class OrderService {

    private static final Logger LOGGER = Logger.getLogger(OrderService.class.getName());

    private static final String INSERT_ORDER_SQL = "INSERT INTO orders (user_id, total_amount, date) VALUES (?, ?, ?)";
    private static final String INSERT_ORDER_ITEM_SQL = "INSERT INTO order_items (order_id, drink_id, quantity) VALUES (?, ?, ?)";
    private static final String SELECT_ORDER_SQL = "SELECT id, user_id, total_amount, date FROM orders WHERE id = ?";
    private static final String SELECT_ORDERS_BY_USER_SQL = "SELECT id, user_id, total_amount, date FROM orders WHERE user_id = ?";
    private static final String SELECT_ALL_ORDERS_SQL = "SELECT id, user_id, total_amount, date FROM orders";
    private static final String SELECT_ORDER_ITEMS_SQL = "SELECT id, order_id, drink_id, quantity FROM order_items WHERE order_id = ?";
    private static final String UPDATE_DRINK_STOCK_SQL = "UPDATE drinks SET stock = stock - ? WHERE id = ? AND stock >= ?";

    /**
     * Create an order with its items. This method performs a transaction:
     * - inserts into orders
     * - inserts each order_item
     * - decrements drink stock (fails if insufficient stock)
     *
     * Returns generated order id on success, or -1 on failure.
     */
    public int createOrder(Order order, List<OrderItem> items) {
        if (order == null || items == null || items.isEmpty()) return -1;

        Connection conn = null;
        PreparedStatement psOrder = null;
        PreparedStatement psItem = null;
        PreparedStatement psUpdateStock = null;
        ResultSet generatedKeys = null;

        try {
            conn = DBConfig.getConnection();
            conn.setAutoCommit(false);

            psOrder = conn.prepareStatement(INSERT_ORDER_SQL, Statement.RETURN_GENERATED_KEYS);
            psOrder.setInt(1, order.getUserId());
            psOrder.setDouble(2, order.getTotalAmount());
            Date d = order.getDate() != null ? order.getDate() : new Date();
            psOrder.setDate(3, new java.sql.Date(d.getTime()));

            int affected = psOrder.executeUpdate();
            if (affected == 0) {
                conn.rollback();
                return -1;
            }

            generatedKeys = psOrder.getGeneratedKeys();
            if (generatedKeys.next()) {
                int orderId = generatedKeys.getInt(1);

                psItem = conn.prepareStatement(INSERT_ORDER_ITEM_SQL);
                psUpdateStock = conn.prepareStatement(UPDATE_DRINK_STOCK_SQL);

                for (OrderItem item : items) {
                    // insert order item
                    psItem.setInt(1, orderId);
                    psItem.setInt(2, item.getDrinkId());
                    psItem.setInt(3, item.getQuantity());
                    psItem.addBatch();

                    // update stock, ensure enough stock exists
                    psUpdateStock.setInt(1, item.getQuantity());
                    psUpdateStock.setInt(2, item.getDrinkId());
                    psUpdateStock.setInt(3, item.getQuantity());
                    psUpdateStock.addBatch();
                }

                int[] itemResults = psItem.executeBatch();
                int[] stockResults = psUpdateStock.executeBatch();

                // verify stock updates succeeded for all items
                for (int res : stockResults) {
                    if (res == 0) {
                        conn.rollback();
                        return -1; // insufficient stock for at least one item
                    }
                }

                conn.commit();
                return orderId;
            } else {
                conn.rollback();
                return -1;
            }

        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to create order", e);
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                LOGGER.log(Level.SEVERE, "Rollback failed", ex);
            }
            return -1;
        } finally {
            DBConfig.closeQuietly(generatedKeys);
            DBConfig.closeQuietly(psOrder);
            DBConfig.closeQuietly(psItem);
            DBConfig.closeQuietly(psUpdateStock);
            DBConfig.closeQuietly(conn);
        }
    }

    public Order getOrderById(int id) {
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ORDER_SQL)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setTotalAmount(rs.getDouble("total_amount"));
                    o.setDate(rs.getDate("date"));
                    return o;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch order by id", e);
        }
        return null;
    }

    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ORDERS_BY_USER_SQL)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setTotalAmount(rs.getDouble("total_amount"));
                    o.setDate(rs.getDate("date"));
                    orders.add(o);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch orders by user", e);
        }
        return orders;
    }

    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ALL_ORDERS_SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setDate(rs.getDate("date"));
                orders.add(o);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch all orders", e);
        }
        return orders;
    }

    public List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ORDER_ITEMS_SQL)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem it = new OrderItem();
                    it.setId(rs.getInt("id"));
                    it.setOrderId(rs.getInt("order_id"));
                    it.setDrinkId(rs.getInt("drink_id"));
                    it.setQuantity(rs.getInt("quantity"));
                    items.add(it);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to fetch order items", e);
        }
        return items;
    }
}
