<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tourism.util.DatabaseConnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Connection Test</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>Database Connection Test</h2>
        <div class="card">
            <div class="card-body">
                <%
                try {
                    // Initialize database connection
                    DatabaseConnection.initialize(application);
                    
                    // Test connection
                    Connection conn = DatabaseConnection.getConnection();
                    if (conn != null) {
                        out.println("<div class='alert alert-success'>✅ Database connection successful!</div>");
                        
                        // Test tables
                        Statement stmt = conn.createStatement();
                        
                        // Test users table
                        try {
                            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM users");
                            if (rs.next()) {
                                out.println("<div class='alert alert-info'>✅ Users table accessible - " + rs.getInt(1) + " records</div>");
                            }
                        } catch (SQLException e) {
                            out.println("<div class='alert alert-danger'>❌ Users table error: " + e.getMessage() + "</div>");
                        }
                        
                        // Test packages table
                        try {
                            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM packages");
                            if (rs.next()) {
                                out.println("<div class='alert alert-info'>✅ Packages table accessible - " + rs.getInt(1) + " records</div>");
                            }
                        } catch (SQLException e) {
                            out.println("<div class='alert alert-danger'>❌ Packages table error: " + e.getMessage() + "</div>");
                        }
                        
                        // Test bookings table
                        try {
                            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM bookings");
                            if (rs.next()) {
                                out.println("<div class='alert alert-info'>✅ Bookings table accessible - " + rs.getInt(1) + " records</div>");
                            }
                        } catch (SQLException e) {
                            out.println("<div class='alert alert-danger'>❌ Bookings table error: " + e.getMessage() + "</div>");
                        }
                        
                        conn.close();
                    } else {
                        out.println("<div class='alert alert-danger'>❌ Database connection failed - connection is null</div>");
                    }
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>❌ Database error: " + e.getMessage() + "</div>");
                    out.println("<div class='alert alert-warning'>");
                    out.println("<h6>Common solutions:</h6>");
                    out.println("<ul>");
                    out.println("<li>Ensure MySQL is running</li>");
                    out.println("<li>Check database credentials in web.xml</li>");
                    out.println("<li>Verify database 'tourism_booking' exists</li>");
                    out.println("<li>Run database/schema.sql to create tables</li>");
                    out.println("</ul>");
                    out.println("</div>");
                    
                    // Print stack trace for debugging
                    out.println("<div class='alert alert-secondary'>");
                    out.println("<h6>Stack trace:</h6>");
                    out.println("<pre>");
                    e.printStackTrace(new java.io.PrintWriter(out));
                    out.println("</pre>");
                    out.println("</div>");
                }
                %>
                
                <div class="mt-3">
                    <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Back to Home</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
