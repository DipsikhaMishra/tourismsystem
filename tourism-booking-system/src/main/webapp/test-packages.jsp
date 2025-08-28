<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tourism.dao.PackageDAO" %>
<%@ page import="com.tourism.model.Package" %>
<%@ page import="com.tourism.util.DatabaseConnection" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Package Test Page</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .section { margin: 20px 0; padding: 15px; border: 1px solid #ddd; }
        .error { color: red; }
        .success { color: green; }
        .info { color: blue; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h1>Package Functionality Test</h1>
    
    <div class="section">
        <h2>1. Database Connection Test</h2>
        <%
        try {
            DatabaseConnection.initialize(application);
            Connection conn = DatabaseConnection.getConnection();
            if (conn != null && !conn.isClosed()) {
                out.println("<p class='success'>✅ Database connection successful</p>");
                conn.close();
            } else {
                out.println("<p class='error'>❌ Database connection failed</p>");
            }
        } catch (Exception e) {
            out.println("<p class='error'>❌ Database connection error: " + e.getMessage() + "</p>");
        }
        %>
    </div>
    
    <div class="section">
        <h2>2. Package Table Structure Check</h2>
        <%
        try {
            Connection conn = DatabaseConnection.getConnection();
            DatabaseMetaData metaData = conn.getMetaData();
            ResultSet tables = metaData.getTables(null, null, "packages", null);
            if (tables.next()) {
                out.println("<p class='success'>✅ Packages table exists</p>");
                
                // Check columns
                ResultSet columns = metaData.getColumns(null, null, "packages", null);
                out.println("<h3>Table Columns:</h3><ul>");
                while (columns.next()) {
                    String columnName = columns.getString("COLUMN_NAME");
                    String dataType = columns.getString("TYPE_NAME");
                    out.println("<li>" + columnName + " (" + dataType + ")</li>");
                }
                out.println("</ul>");
                columns.close();
            } else {
                out.println("<p class='error'>❌ Packages table does not exist</p>");
            }
            tables.close();
            conn.close();
        } catch (Exception e) {
            out.println("<p class='error'>❌ Error checking table structure: " + e.getMessage() + "</p>");
        }
        %>
    </div>
    
    <div class="section">
        <h2>3. Package Count Check</h2>
        <%
        try {
            Connection conn = DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement("SELECT COUNT(*) as total, COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) as active FROM packages");
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                int total = rs.getInt("total");
                int active = rs.getInt("active");
                out.println("<p class='info'>📊 Total packages: " + total + "</p>");
                out.println("<p class='info'>📊 Active packages: " + active + "</p>");
                
                if (total == 0) {
                    out.println("<p class='error'>❌ No packages found in database</p>");
                    out.println("<p class='info'>💡 You need to run the insert-10-packages.sql script to add sample packages</p>");
                } else if (active == 0) {
                    out.println("<p class='error'>❌ No active packages found</p>");
                    out.println("<p class='info'>💡 All packages may have status other than 'ACTIVE'</p>");
                }
            }
            rs.close();
            stmt.close();
            conn.close();
        } catch (Exception e) {
            out.println("<p class='error'>❌ Error checking package count: " + e.getMessage() + "</p>");
        }
        %>
    </div>
    
    <div class="section">
        <h2>4. PackageDAO Test</h2>
        <%
        try {
            PackageDAO packageDAO = new PackageDAO();
            List<Package> packages = packageDAO.getAllPackages();
            
            if (packages != null) {
                out.println("<p class='success'>✅ PackageDAO.getAllPackages() executed successfully</p>");
                out.println("<p class='info'>📦 Retrieved " + packages.size() + " packages</p>");
                
                if (packages.size() > 0) {
                    out.println("<h3>Package Details:</h3>");
                    out.println("<table>");
                    out.println("<tr><th>ID</th><th>Title</th><th>Location</th><th>Price</th><th>Status</th><th>Available Slots</th></tr>");
                    for (Package pkg : packages) {
                        out.println("<tr>");
                        out.println("<td>" + pkg.getId() + "</td>");
                        out.println("<td>" + pkg.getTitle() + "</td>");
                        out.println("<td>" + pkg.getLocation() + "</td>");
                        out.println("<td>₹" + pkg.getPrice() + "</td>");
                        out.println("<td>" + pkg.getStatus() + "</td>");
                        out.println("<td>" + pkg.getAvailableSlots() + "</td>");
                        out.println("</tr>");
                    }
                    out.println("</table>");
                } else {
                    out.println("<p class='error'>❌ No packages returned by PackageDAO</p>");
                }
            } else {
                out.println("<p class='error'>❌ PackageDAO.getAllPackages() returned null</p>");
            }
        } catch (Exception e) {
            out.println("<p class='error'>❌ PackageDAO error: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
        %>
    </div>
    
    <div class="section">
        <h2>5. Sample Package Insertion</h2>
        <p>If no packages exist, click the button below to insert sample packages:</p>
        <form method="post">
            <input type="hidden" name="action" value="insertSamples">
            <button type="submit" style="padding: 10px 20px; background: #007bff; color: white; border: none; cursor: pointer;">Insert Sample Packages</button>
        </form>
        
        <%
        if ("insertSamples".equals(request.getParameter("action"))) {
            try {
                Connection conn = DatabaseConnection.getConnection();
                
                // First clear existing packages
                PreparedStatement clearStmt = conn.prepareStatement("DELETE FROM packages");
                clearStmt.executeUpdate();
                clearStmt.close();
                
                // Insert sample packages
                String insertSQL = "INSERT INTO packages (title, location, price, duration, description, image_url, package_type, max_capacity, available_slots, start_date, end_date, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement insertStmt = conn.prepareStatement(insertSQL);
                
                // Sample package 1
                insertStmt.setString(1, "Golden Triangle Tour");
                insertStmt.setString(2, "Delhi-Agra-Jaipur");
                insertStmt.setBigDecimal(3, new java.math.BigDecimal("15000.00"));
                insertStmt.setInt(4, 5);
                insertStmt.setString(5, "Explore the magnificent Golden Triangle covering Delhi, Agra, and Jaipur");
                insertStmt.setString(6, "https://via.placeholder.com/400x200?text=Golden+Triangle");
                insertStmt.setString(7, "CULTURAL");
                insertStmt.setInt(8, 20);
                insertStmt.setInt(9, 20);
                insertStmt.setDate(10, java.sql.Date.valueOf("2024-01-15"));
                insertStmt.setDate(11, java.sql.Date.valueOf("2024-12-31"));
                insertStmt.setString(12, "ACTIVE");
                insertStmt.executeUpdate();
                
                // Sample package 2
                insertStmt.setString(1, "Kerala Backwaters Cruise");
                insertStmt.setString(2, "Kerala");
                insertStmt.setBigDecimal(3, new java.math.BigDecimal("25000.00"));
                insertStmt.setInt(4, 6);
                insertStmt.setString(5, "Experience the serene backwaters of Kerala with traditional houseboat stays");
                insertStmt.setString(6, "https://via.placeholder.com/400x200?text=Kerala+Backwaters");
                insertStmt.setString(7, "NATURE");
                insertStmt.setInt(8, 15);
                insertStmt.setInt(9, 15);
                insertStmt.setDate(10, java.sql.Date.valueOf("2024-01-01"));
                insertStmt.setDate(11, java.sql.Date.valueOf("2024-12-31"));
                insertStmt.setString(12, "ACTIVE");
                insertStmt.executeUpdate();
                
                // Sample package 3
                insertStmt.setString(1, "Goa Beach Festival");
                insertStmt.setString(2, "Goa");
                insertStmt.setBigDecimal(3, new java.math.BigDecimal("14000.00"));
                insertStmt.setInt(4, 5);
                insertStmt.setString(5, "Relax on pristine beaches of Goa with water sports and beach parties");
                insertStmt.setString(6, "https://via.placeholder.com/400x200?text=Goa+Beach");
                insertStmt.setString(7, "BEACH");
                insertStmt.setInt(8, 25);
                insertStmt.setInt(9, 25);
                insertStmt.setDate(10, java.sql.Date.valueOf("2024-01-01"));
                insertStmt.setDate(11, java.sql.Date.valueOf("2024-12-31"));
                insertStmt.setString(12, "ACTIVE");
                insertStmt.executeUpdate();
                
                insertStmt.close();
                conn.close();
                
                out.println("<p class='success'>✅ Sample packages inserted successfully!</p>");
                out.println("<p class='info'>💡 Refresh this page to see the updated package count</p>");
                
            } catch (Exception e) {
                out.println("<p class='error'>❌ Error inserting sample packages: " + e.getMessage() + "</p>");
            }
        }
        %>
    </div>
    
    <div class="section">
        <h2>6. Navigation Links</h2>
        <p><a href="<%= request.getContextPath() %>/packages" target="_blank">🔗 View Packages Page</a></p>
        <p><a href="<%= request.getContextPath() %>/" target="_blank">🔗 Home Page</a></p>
        <p><a href="<%= request.getContextPath() %>/test-packages.jsp">🔄 Refresh This Test Page</a></p>
    </div>
</body>
</html>
