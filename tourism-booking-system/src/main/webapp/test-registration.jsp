<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tourism.dao.UserDAO" %>
<%@ page import="com.tourism.model.User" %>
<%@ page import="com.tourism.util.DatabaseConnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Test</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>User Registration Test</h2>
        <div class="card">
            <div class="card-body">
                <%
                try {
                    // Initialize database connection
                    DatabaseConnection.initialize(application);
                    
                    // Test database connection
                    Connection conn = DatabaseConnection.getConnection();
                    if (conn != null) {
                        out.println("<div class='alert alert-success'>✅ Database connection successful!</div>");
                        
                        // Check users table structure
                        DatabaseMetaData metaData = conn.getMetaData();
                        ResultSet columns = metaData.getColumns(null, null, "users", null);
                        
                        out.println("<div class='alert alert-info'>");
                        out.println("<strong>Users table structure:</strong><br>");
                        while (columns.next()) {
                            String columnName = columns.getString("COLUMN_NAME");
                            String dataType = columns.getString("TYPE_NAME");
                            int columnSize = columns.getInt("COLUMN_SIZE");
                            String nullable = columns.getString("IS_NULLABLE");
                            out.println(columnName + " (" + dataType + "(" + columnSize + "), nullable: " + nullable + ")<br>");
                        }
                        out.println("</div>");
                        
                        // Test user registration
                        UserDAO userDAO = new UserDAO();
                        
                        // Create test user
                        User testUser = new User("Test User", "test@example.com", "password123", "1234567890");
                        
                        // Check if email already exists
                        if (userDAO.emailExists("test@example.com")) {
                            out.println("<div class='alert alert-warning'>⚠️ Test email already exists</div>");
                        } else {
                            out.println("<div class='alert alert-info'>✅ Test email is available</div>");
                        }
                        
                        // Try registration
                        boolean registrationResult = userDAO.registerUser(testUser);
                        
                        if (registrationResult) {
                            out.println("<div class='alert alert-success'>✅ User registration test successful!</div>");
                        } else {
                            out.println("<div class='alert alert-danger'>❌ User registration test failed</div>");
                        }
                        
                        conn.close();
                    } else {
                        out.println("<div class='alert alert-danger'>❌ Database connection failed</div>");
                    }
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>❌ Error: " + e.getMessage() + "</div>");
                    out.println("<div class='alert alert-warning'>");
                    out.println("<h6>Common registration issues:</h6>");
                    out.println("<ul>");
                    out.println("<li>Database connection not available</li>");
                    out.println("<li>Users table doesn't exist</li>");
                    out.println("<li>BCrypt library not available</li>");
                    out.println("<li>Email already exists</li>");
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
                    <a href="${pageContext.request.contextPath}/register" class="btn btn-primary">Try Registration</a>
                    <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">Back to Home</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
