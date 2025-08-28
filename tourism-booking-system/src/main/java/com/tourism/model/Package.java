package com.tourism.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Timestamp;

public class Package {
    private int id;
    private String title;
    private String location;
    private BigDecimal price;
    private int duration;
    private String description;
    private String imageUrl;
    private String packageType;
    private int maxCapacity;
    private int availableSlots;
    private Date startDate;
    private Date endDate;
    private String status;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    public Package() {}
    
    public Package(String title, String location, BigDecimal price, int duration, 
                   String description, String imageUrl, String packageType) {
        this.title = title;
        this.location = location;
        this.price = price;
        this.duration = duration;
        this.description = description;
        this.imageUrl = imageUrl;
        this.packageType = packageType;
        this.status = "ACTIVE";
        this.maxCapacity = 50;
        this.availableSlots = 50;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    
    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }
    
    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    
    public String getPackageType() { return packageType; }
    public void setPackageType(String packageType) { this.packageType = packageType; }
    
    public int getMaxCapacity() { return maxCapacity; }
    public void setMaxCapacity(int maxCapacity) { this.maxCapacity = maxCapacity; }
    
    public int getAvailableSlots() { return availableSlots; }
    public void setAvailableSlots(int availableSlots) { this.availableSlots = availableSlots; }
    
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    
    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    
    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
}
