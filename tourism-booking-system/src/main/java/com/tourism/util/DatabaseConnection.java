package com.tourism.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.servlet.ServletContext;

public class DatabaseConnection {
    private static String DB_URL;
    private static String DB_USERNAME;
    private static String DB_PASSWORD;
    private static String DB_DRIVER;
    
    public static void initialize(ServletContext context) {
        DB_URL = context.getInitParameter("db.url");
        DB_USERNAME = context.getInitParameter("db.username");
        DB_PASSWORD = context.getInitParameter("db.password");
        DB_DRIVER = context.getInitParameter("db.driver");
        
        try {
            Class.forName(DB_DRIVER);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Database driver not found", e);
        }
    }
    
    public static Connection getConnection() throws SQLException {
        if (DB_URL == null) {
            throw new IllegalStateException("Database connection not initialized");
        }
        return DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
    }
    
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
