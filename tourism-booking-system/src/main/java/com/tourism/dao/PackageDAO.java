package com.tourism.dao;

import com.tourism.model.Package;
import com.tourism.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PackageDAO {
    
    public List<Package> getAllPackages() {
        List<Package> packages = new ArrayList<>();
        
        // First check what packages exist in the database
        String checkSql = "SELECT COUNT(*) as total, COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) as active FROM packages";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkSql);
             ResultSet checkRs = checkStmt.executeQuery()) {
            
            if (checkRs.next()) {
                int total = checkRs.getInt("total");
                int active = checkRs.getInt("active");
                System.out.println("📊 Database has " + total + " total packages, " + active + " active");
            }
        } catch (SQLException e) {
            System.err.println("❌ Error checking package counts: " + e.getMessage());
        }
        
        // Try to get packages regardless of status first to see what's there
        String sql = "SELECT * FROM packages ORDER BY created_at DESC";
        
        System.out.println("🔍 PackageDAO.getAllPackages() - Executing query: " + sql);
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            if (conn == null) {
                System.err.println("❌ Database connection is null in getAllPackages");
                return packages;
            }
            
            int count = 0;
            while (rs.next()) {
                String status = rs.getString("status");
                System.out.println("📦 Found package: " + rs.getString("title") + " (status: " + status + ")");
                
                // Only add ACTIVE packages to the result
                if ("ACTIVE".equals(status)) {
                    packages.add(mapResultSetToPackage(rs));
                }
                count++;
            }
            
            System.out.println("✅ Found " + count + " total packages, " + packages.size() + " active packages");
            
        } catch (SQLException e) {
            System.err.println("❌ SQL error in getAllPackages: " + e.getMessage());
            e.printStackTrace();
        }
        
        return packages;
    }
    
    public Package getPackageById(int id) {
        String sql = "SELECT * FROM packages WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToPackage(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public List<Package> searchPackages(String location, String packageType, Double minPrice, Double maxPrice) {
        List<Package> packages = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM packages WHERE status = 'ACTIVE'");
        List<Object> parameters = new ArrayList<>();
        
        if (location != null && !location.trim().isEmpty()) {
            sql.append(" AND location LIKE ?");
            parameters.add("%" + location + "%");
        }
        
        if (packageType != null && !packageType.trim().isEmpty() && !packageType.equals("ALL")) {
            sql.append(" AND package_type = ?");
            parameters.add(packageType);
        }
        
        if (minPrice != null && minPrice > 0) {
            sql.append(" AND price >= ?");
            parameters.add(minPrice);
        }
        
        if (maxPrice != null && maxPrice > 0) {
            sql.append(" AND price <= ?");
            parameters.add(maxPrice);
        }
        
        sql.append(" ORDER BY created_at DESC");
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < parameters.size(); i++) {
                stmt.setObject(i + 1, parameters.get(i));
            }
            
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                packages.add(mapResultSetToPackage(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return packages;
    }
    
    public boolean addPackage(Package pkg) {
        String sql = "INSERT INTO packages (title, location, price, duration, description, image_url, package_type, max_capacity, available_slots, start_date, end_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, pkg.getTitle());
            stmt.setString(2, pkg.getLocation());
            stmt.setBigDecimal(3, pkg.getPrice());
            stmt.setInt(4, pkg.getDuration());
            stmt.setString(5, pkg.getDescription());
            stmt.setString(6, pkg.getImageUrl());
            stmt.setString(7, pkg.getPackageType());
            stmt.setInt(8, pkg.getMaxCapacity());
            stmt.setInt(9, pkg.getAvailableSlots());
            stmt.setDate(10, pkg.getStartDate());
            stmt.setDate(11, pkg.getEndDate());
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updatePackage(Package pkg) {
        String sql = "UPDATE packages SET title = ?, location = ?, price = ?, duration = ?, description = ?, image_url = ?, package_type = ?, max_capacity = ?, available_slots = ?, start_date = ?, end_date = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, pkg.getTitle());
            stmt.setString(2, pkg.getLocation());
            stmt.setBigDecimal(3, pkg.getPrice());
            stmt.setInt(4, pkg.getDuration());
            stmt.setString(5, pkg.getDescription());
            stmt.setString(6, pkg.getImageUrl());
            stmt.setString(7, pkg.getPackageType());
            stmt.setInt(8, pkg.getMaxCapacity());
            stmt.setInt(9, pkg.getAvailableSlots());
            stmt.setDate(10, pkg.getStartDate());
            stmt.setDate(11, pkg.getEndDate());
            stmt.setInt(12, pkg.getId());
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deletePackage(int id) {
        String sql = "UPDATE packages SET status = 'INACTIVE' WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateAvailableSlots(int packageId, int slotsToReduce) {
        String sql = "UPDATE packages SET available_slots = available_slots - ? WHERE id = ? AND available_slots >= ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, slotsToReduce);
            stmt.setInt(2, packageId);
            stmt.setInt(3, slotsToReduce);
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private Package mapResultSetToPackage(ResultSet rs) throws SQLException {
        Package pkg = new Package();
        pkg.setId(rs.getInt("id"));
        pkg.setTitle(rs.getString("title"));
        pkg.setLocation(rs.getString("location"));
        pkg.setPrice(rs.getBigDecimal("price"));
        pkg.setDuration(rs.getInt("duration"));
        pkg.setDescription(rs.getString("description"));
        pkg.setImageUrl(rs.getString("image_url"));
        pkg.setPackageType(rs.getString("package_type"));
        pkg.setMaxCapacity(rs.getInt("max_capacity"));
        pkg.setAvailableSlots(rs.getInt("available_slots"));
        pkg.setStartDate(rs.getDate("start_date"));
        pkg.setEndDate(rs.getDate("end_date"));
        pkg.setStatus(rs.getString("status"));
        pkg.setCreatedAt(rs.getTimestamp("created_at"));
        pkg.setUpdatedAt(rs.getTimestamp("updated_at"));
        return pkg;
    }
}
