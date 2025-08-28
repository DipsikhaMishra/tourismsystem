package com.tourism.util;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseTestUtil {
    
    public static void testDatabaseConnection() {
        try (Connection conn = DatabaseConnection.getConnection()) {
            System.out.println("✅ Database connection successful!");
            
            // Test if tables exist
            Statement stmt = conn.createStatement();
            stmt.executeQuery("SELECT COUNT(*) FROM users");
            System.out.println("✅ Users table accessible");
            
            stmt.executeQuery("SELECT COUNT(*) FROM packages");
            System.out.println("✅ Packages table accessible");
            
            stmt.executeQuery("SELECT COUNT(*) FROM bookings");
            System.out.println("✅ Bookings table accessible");
            
            stmt.executeQuery("SELECT COUNT(*) FROM admin");
            System.out.println("✅ Admin table accessible");
            
        } catch (SQLException e) {
            System.err.println("❌ Database connection failed: " + e.getMessage());
            System.err.println("Common solutions:");
            System.err.println("1. Ensure MySQL is running");
            System.err.println("2. Check database credentials in web.xml");
            System.err.println("3. Verify database 'tourism_booking' exists");
            System.err.println("4. Run database/schema.sql to create tables");
        }
    }
    
    public static void main(String[] args) {
        // For standalone testing
        testDatabaseConnection();
    }
}
