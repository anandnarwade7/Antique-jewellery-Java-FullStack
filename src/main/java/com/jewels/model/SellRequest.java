package com.jewels.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * Model class representing a sell request submitted by a user.
 */
public class SellRequest {
    private int id;
    private int userId;
    private String productName;
    private String category;
    private BigDecimal price;
    private String description;
    private BigDecimal weightGrams;
    private String material;
    private String era;
    private String imagePath;
    private String status;
    private LocalDateTime submittedAt;

    // Constructors
    public SellRequest() {
        this.status = "Pending"; // default status
        this.submittedAt = LocalDateTime.now();
    }

    public SellRequest(int userId, String productName, String category, BigDecimal price, String description,
                       BigDecimal weightGrams, String material, String era, String imagePath) {
        this.userId = userId;
        this.productName = productName;
        this.category = category;
        this.price = price;
        this.description = description;
        this.weightGrams = weightGrams;
        this.material = material;
        this.era = era;
        this.imagePath = imagePath;
        this.status = "Pending";
        this.submittedAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public BigDecimal getWeightGrams() { return weightGrams; }
    public void setWeightGrams(BigDecimal weightGrams) { this.weightGrams = weightGrams; }

    public String getMaterial() { return material; }
    public void setMaterial(String material) { this.material = material; }

    public String getEra() { return era; }
    public void setEra(String era) { this.era = era; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getSubmittedAt() { return submittedAt; }
    public void setSubmittedAt(LocalDateTime submittedAt) { this.submittedAt = submittedAt; }
}
