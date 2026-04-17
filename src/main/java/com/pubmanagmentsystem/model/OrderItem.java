package com.pubmanagmentsystem.model;

import java.io.Serializable;

/**
 * Model representing an item within an order in the Pub Management System.
 */
public class OrderItem implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private int orderId;
    private int drinkId;
    private int quantity;

    public OrderItem() {
        // default constructor
    }

    public OrderItem(int id, int orderId, int drinkId, int quantity) {
        this.id = id;
        this.orderId = orderId;
        this.drinkId = drinkId;
        this.quantity = quantity;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getDrinkId() {
        return drinkId;
    }

    public void setDrinkId(int drinkId) {
        this.drinkId = drinkId;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    @Override
    public String toString() {
        return "OrderItem{" +
                "id=" + id +
                ", orderId=" + orderId +
                ", drinkId=" + drinkId +
                ", quantity=" + quantity +
                '}';
    }
}
