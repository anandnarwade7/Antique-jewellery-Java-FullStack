package com.jewels.model;

import java.util.Date;
import java.util.List;

public class Order {
    private int id;
    private int userId;
    private double totalAmount;
    private Date orderDate;
    private String status;
    private List<OrderItem> items;

    private User user; // ✅ New field for admin to view user details

    public Order() {
        this.status = "Pending"; // Default status
    }

    public Order(int id, int userId, double totalAmount, Date orderDate, String status, List<OrderItem> items) {
        this.id = id;
        this.userId = userId;
        this.totalAmount = totalAmount;
        this.orderDate = orderDate;
        this.status = status != null ? status : "Pending";
        this.items = items;
    }

    // Getters and Setters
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

    public Date getOrderDate() {
        return orderDate;
    }
    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public String getStatus() {
        return status != null ? status : "Pending";
    }
    public void setStatus(String status) {
        this.status = status;
    }

    public List<OrderItem> getItems() {
        return items;
    }
    public void setItems(List<OrderItem> items) {
        this.items = items;
    }

    // ✅ Getters and Setters for User object
    public User getUser() {
        return user;
    }
    public void setUser(User user) {
        this.user = user;
    }
}