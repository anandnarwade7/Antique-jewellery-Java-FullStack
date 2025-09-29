package com.jewels.model;

import java.math.BigDecimal;

public class Product {
    private int id;
    private String name;
    private String description;
    private String category;
    private BigDecimal price;
    private BigDecimal weightGrams;
    private String material;
    private String era;
    private int stockQuantity;
    private String primaryImagePath;
    private boolean featured;
    private BigDecimal discount;

    // Constructors
    public Product() {
        this.price = BigDecimal.ZERO;
        this.weightGrams = BigDecimal.ZERO;
        this.discount = BigDecimal.ZERO;
    }

    public Product(int id, String name, String description, String category, BigDecimal price,
                   BigDecimal weightGrams, String material, String era, int stockQuantity,
                   String primaryImagePath, boolean featured, BigDecimal discount) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.category = category;
        this.price = price != null ? price : BigDecimal.ZERO;
        this.weightGrams = weightGrams != null ? weightGrams : BigDecimal.ZERO;
        this.material = material;
        this.era = era;
        this.stockQuantity = stockQuantity;
        this.primaryImagePath = primaryImagePath;
        this.featured = featured;
        this.discount = discount != null ? discount : BigDecimal.ZERO;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price != null ? price : BigDecimal.ZERO;
    }

    public BigDecimal getWeightGrams() {
        return weightGrams;
    }

    public void setWeightGrams(BigDecimal weightGrams) {
        this.weightGrams = weightGrams != null ? weightGrams : BigDecimal.ZERO;
    }

    public String getMaterial() {
        return material;
    }

    public void setMaterial(String material) {
        this.material = material;
    }

    public String getEra() {
        return era;
    }

    public void setEra(String era) {
        this.era = era;
    }

    public int getStockQuantity() {
        return stockQuantity;
    }

    public void setStockQuantity(int stockQuantity) {
        this.stockQuantity = stockQuantity;
    }

    public String getPrimaryImagePath() {
        return primaryImagePath;
    }

    public void setPrimaryImagePath(String primaryImagePath) {
        this.primaryImagePath = primaryImagePath;
    }

    public boolean isFeatured() {
        return featured;
    }

    public void setFeatured(boolean featured) {
        this.featured = featured;
    }

    public BigDecimal getDiscount() {
        return discount;
    }

    public void setDiscount(BigDecimal discount) {
        this.discount = discount != null ? discount : BigDecimal.ZERO;
    }

    // Helper: get discounted price if discount exists
    public BigDecimal getDiscountedPrice() {
        if (discount == null || discount.compareTo(BigDecimal.ZERO) == 0) {
            return price;
        }
        return price.subtract(discount);
    }
}
