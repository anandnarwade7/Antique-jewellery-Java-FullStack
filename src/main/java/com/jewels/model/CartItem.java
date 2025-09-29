package com.jewels.model;

import java.math.BigDecimal;

public class CartItem {
    private int productId;
    private Product product; // Optional: for full product details if needed
    private String name;     // ✅ Use this as product name
    private double price;
    private int quantity;
    private String imageUrl;

    // Constructors
    public CartItem() {}

    public CartItem(int productId, String name, double price, int quantity, String imageUrl) {
        this.productId = productId;
        this.name = name;
        this.price = price;
        this.quantity = quantity;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public BigDecimal getTotalPrice() {
        return BigDecimal.valueOf(price).multiply(BigDecimal.valueOf(quantity));
    }
}
