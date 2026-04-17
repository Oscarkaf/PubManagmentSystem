package com.pubmanagmentsystem.model;

import java.io.Serializable;
import java.util.Date;

/**
 * Model representing an order in the Pub Management System.
 */
public class Order implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private int userId;
    private double totalAmount;
    private Date date;

    public Order() {
        // default constructor
    }

    public Order(int id, int userId, double totalAmount, Date date) {
        this.id = id;
        this.userId = userId;
        this.totalAmount = totalAmount;
        this.date = date;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }

    @Override
    public String toString() {
        return "Order{" +
                "id=" + id +
                ", userId=" + userId +
                ", totalAmount=" + totalAmount +
                ", date=" + date +
                '}';
    }
}
