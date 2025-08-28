<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.tourism.util.DatabaseConnection" %>
<%@ page import="com.tourism.dao.*" %>
<%@ page import="com.tourism.model.*" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complete System Test - Tourism Booking System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .test-section { margin: 20px 0; padding: 20px; border-radius: 8px; }
        .test-pass { background-color: #d4edda; border: 1px solid #c3e6cb; }
        .test-fail { background-color: #f8d7da; border: 1px solid #f5c6cb; }
        .test-info { background-color: #d1ecf1; border: 1px solid #bee5eb; }
    </style>
</head>
<body>
    <div class="container mt-4">
        <h1 class="text-center mb-4">🧪 Complete System Test</h1>
        
        <%
        DatabaseConnection.initialize(application);
        boolean allTestsPassed = true;
        %>
        
        <!-- Database Connection Test -->
        <div class="test-section">
            <h3>🔌 Database Connection Test</h3>
            <%
            try (Connection conn = DatabaseConnection.getConnection()) {
                if (conn != null && !conn.isClosed()) {
                    out.println("<div class='alert alert-success'>✅ Database connection successful</div>");
                } else {
                    out.println("<div class='alert alert-danger'>❌ Database connection failed</div>");
                    allTestsPassed = false;
                }
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>❌ Database connection error: " + e.getMessage() + "</div>");
                allTestsPassed = false;
            }
            %>
        </div>
        
        <!-- Table Structure Test -->
        <div class="test-section">
            <h3>🗄️ Database Tables Test</h3>
            <%
            String[] tables = {"users", "admin", "packages", "bookings"};
            for (String table : tables) {
                try (Connection conn = DatabaseConnection.getConnection();
                     Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM " + table)) {
                    
                    if (rs.next()) {
                        int count = rs.getInt(1);
                        out.println("<div class='alert alert-success'>✅ Table '" + table + "' exists with " + count + " records</div>");
                    }
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>❌ Table '" + table + "' error: " + e.getMessage() + "</div>");
                    allTestsPassed = false;
                }
            }
            %>
        </div>
        
        <!-- User Authentication Test -->
        <div class="test-section">
            <h3>👤 User Authentication Test</h3>
            <%
            try {
                UserDAO userDAO = new UserDAO();
                User testUser = userDAO.authenticateUser("john@example.com", "user123");
                if (testUser != null) {
                    out.println("<div class='alert alert-success'>✅ User authentication successful for: " + testUser.getName() + "</div>");
                } else {
                    out.println("<div class='alert alert-warning'>⚠️ User authentication failed - check if test user exists</div>");
                }
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>❌ User authentication error: " + e.getMessage() + "</div>");
                allTestsPassed = false;
            }
            %>
        </div>
        
        <!-- Admin Authentication Test -->
        <div class="test-section">
            <h3>👨‍💼 Admin Authentication Test</h3>
            <%
            try {
                AdminDAO adminDAO = new AdminDAO();
                Admin testAdmin = adminDAO.authenticateAdmin("admin", "admin123");
                if (testAdmin != null) {
                    out.println("<div class='alert alert-success'>✅ Admin authentication successful for: " + testAdmin.getUsername() + "</div>");
                } else {
                    out.println("<div class='alert alert-warning'>⚠️ Admin authentication failed - check if test admin exists</div>");
                }
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>❌ Admin authentication error: " + e.getMessage() + "</div>");
                allTestsPassed = false;
            }
            %>
        </div>
        
        <!-- Package Retrieval Test -->
        <div class="test-section">
            <h3>📦 Package Retrieval Test</h3>
            <%
            try {
                PackageDAO packageDAO = new PackageDAO();
                List<Package> packages = packageDAO.getAllPackages();
                if (packages != null && !packages.isEmpty()) {
                    out.println("<div class='alert alert-success'>✅ Package retrieval successful - Found " + packages.size() + " packages</div>");
                    for (Package pkg : packages) {
                        out.println("<div class='alert alert-info'>📦 " + pkg.getName() + " - $" + pkg.getPrice() + "</div>");
                    }
                } else {
                    out.println("<div class='alert alert-warning'>⚠️ No packages found - database may be empty</div>");
                }
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>❌ Package retrieval error: " + e.getMessage() + "</div>");
                allTestsPassed = false;
            }
            %>
        </div>
        
        <!-- User Registration Test -->
        <div class="test-section">
            <h3>📝 User Registration Test</h3>
            <%
            try {
                UserDAO userDAO = new UserDAO();
                User testUser = new User();
                testUser.setName("Test User " + System.currentTimeMillis());
                testUser.setEmail("test" + System.currentTimeMillis() + "@example.com");
                testUser.setPassword("testpass123");
                testUser.setPhone("1234567890");
                testUser.setRole("user");
                
                boolean registered = userDAO.registerUser(testUser);
                if (registered) {
                    out.println("<div class='alert alert-success'>✅ User registration test successful</div>");
                } else {
                    out.println("<div class='alert alert-danger'>❌ User registration test failed</div>");
                    allTestsPassed = false;
                }
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>❌ User registration error: " + e.getMessage() + "</div>");
                allTestsPassed = false;
            }
            %>
        </div>
        
        <!-- Overall Test Result -->
        <div class="test-section <%= allTestsPassed ? "test-pass" : "test-fail" %>">
            <h2 class="text-center">
                <%= allTestsPassed ? "🎉 All Tests Passed!" : "❌ Some Tests Failed" %>
            </h2>
            <p class="text-center">
                <%= allTestsPassed ? "Your tourism booking system is ready to use!" : "Please check the failed tests above and fix any issues." %>
            </p>
        </div>
        
        <!-- Quick Links -->
        <div class="test-section test-info">
            <h3>🔗 Quick Links</h3>
            <div class="row">
                <div class="col-md-3">
                    <a href="${pageContext.request.contextPath}/" class="btn btn-primary w-100">Home</a>
                </div>
                <div class="col-md-3">
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-success w-100">User Login</a>
                </div>
                <div class="col-md-3">
                    <a href="${pageContext.request.contextPath}/admin/login" class="btn btn-warning w-100">Admin Login</a>
                </div>
                <div class="col-md-3">
                    <a href="${pageContext.request.contextPath}/packages" class="btn btn-info w-100">View Packages</a>
                </div>
            </div>
        </div>
        
        <!-- Default Credentials -->
        <div class="test-section test-info">
            <h3>🔑 Default Credentials</h3>
            <div class="row">
                <div class="col-md-6">
                    <h5>Admin Login:</h5>
                    <p><strong>Username:</strong> admin<br><strong>Password:</strong> admin123</p>
                </div>
                <div class="col-md-6">
                    <h5>User Login:</h5>
                    <p><strong>Email:</strong> john@example.com<br><strong>Password:</strong> user123</p>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
