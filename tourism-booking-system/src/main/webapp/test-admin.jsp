<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tourism.dao.AdminDAO" %>
<%@ page import="com.tourism.model.Admin" %>
<%@ page import="com.tourism.util.DatabaseConnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Authentication Test</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>Admin Authentication Test</h2>
        <div class="card">
            <div class="card-body">
                <%
                try {
                    // Initialize database connection
                    DatabaseConnection.initialize(application);
                    
                    // Test admin table exists and has data
                    Connection conn = DatabaseConnection.getConnection();
                    if (conn != null) {
                        out.println("<div class='alert alert-success'>✅ Database connection successful!</div>");
                        
                        // Check admin table
                        PreparedStatement stmt = conn.prepareStatement("SELECT * FROM admin");
                        ResultSet rs = stmt.executeQuery();
                        
                        if (rs.next()) {
                            out.println("<div class='alert alert-info'>✅ Admin table has data</div>");
                            out.println("<div class='alert alert-secondary'>");
                            out.println("<strong>Admin Record:</strong><br>");
                            out.println("ID: " + rs.getInt("id") + "<br>");
                            out.println("Username: " + rs.getString("username") + "<br>");
                            out.println("Email: " + rs.getString("email") + "<br>");
                            out.println("Full Name: " + rs.getString("full_name") + "<br>");
                            out.println("Password Hash: " + rs.getString("password").substring(0, 20) + "...<br>");
                            out.println("</div>");
                        } else {
                            out.println("<div class='alert alert-warning'>⚠️ No admin records found</div>");
                        }
                        
                        // Test authentication with AdminDAO
                        AdminDAO adminDAO = new AdminDAO();
                        Admin admin = adminDAO.authenticateAdmin("admin", "admin123");
                        
                        if (admin != null) {
                            out.println("<div class='alert alert-success'>✅ Admin authentication successful!</div>");
                            out.println("<div class='alert alert-info'>");
                            out.println("<strong>Authenticated Admin:</strong><br>");
                            out.println("Username: " + admin.getUsername() + "<br>");
                            out.println("Full Name: " + admin.getFullName() + "<br>");
                            out.println("</div>");
                        } else {
                            out.println("<div class='alert alert-danger'>❌ Admin authentication failed</div>");
                            out.println("<div class='alert alert-warning'>");
                            out.println("<strong>Possible issues:</strong><br>");
                            out.println("1. BCrypt library not available<br>");
                            out.println("2. Password hash mismatch<br>");
                            out.println("3. Database connection issue<br>");
                            out.println("</div>");
                        }
                        
                        conn.close();
                    } else {
                        out.println("<div class='alert alert-danger'>❌ Database connection failed</div>");
                    }
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>❌ Error: " + e.getMessage() + "</div>");
                    out.println("<div class='alert alert-secondary'>");
                    out.println("<h6>Stack trace:</h6>");
                    out.println("<pre>");
                    e.printStackTrace(new java.io.PrintWriter(out));
                    out.println("</pre>");
                    out.println("</div>");
                }
                %>
                
                <div class="mt-3">
                    <a href="${pageContext.request.contextPath}/admin/login" class="btn btn-primary">Try Admin Login</a>
                    <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">Back to Home</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
