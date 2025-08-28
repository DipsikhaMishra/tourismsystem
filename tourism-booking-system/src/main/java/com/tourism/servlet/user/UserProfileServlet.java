package com.tourism.servlet.user;

import com.tourism.dao.UserDAO;
import com.tourism.model.User;
import com.tourism.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class UserProfileServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        DatabaseConnection.initialize(getServletContext());
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        // Refresh user data from database
        User currentUser = userDAO.getUserById(user.getId());
        if (currentUser != null) {
            session.setAttribute("user", currentUser);
            request.setAttribute("user", currentUser);
        }
        
        request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("updateProfile".equals(action)) {
            handleUpdateProfile(request, response, user, session);
        } else if ("changePassword".equals(action)) {
            handleChangePassword(request, response, user);
        }
    }
    
    private void handleUpdateProfile(HttpServletRequest request, HttpServletResponse response,
                                   User user, HttpSession session) throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        
        if (name == null || name.trim().isEmpty() || phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Name and phone are required");
            request.setAttribute("user", user);
            request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
            return;
        }
        
        user.setName(name.trim());
        user.setPhone(phone.trim());
        
        if (userDAO.updateUser(user)) {
            session.setAttribute("user", user);
            session.setAttribute("userName", user.getName());
            request.setAttribute("success", "Profile updated successfully");
        } else {
            request.setAttribute("error", "Failed to update profile");
        }
        
        request.setAttribute("user", user);
        request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
    }
    
    private void handleChangePassword(HttpServletRequest request, HttpServletResponse response,
                                    User user) throws ServletException, IOException {
        
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        
        if (currentPassword == null || currentPassword.trim().isEmpty() ||
            newPassword == null || newPassword.trim().isEmpty() ||
            confirmPassword == null || confirmPassword.trim().isEmpty()) {
            
            request.setAttribute("passwordError", "All password fields are required");
            request.setAttribute("user", user);
            request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
            return;
        }
        
        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("passwordError", "New passwords do not match");
            request.setAttribute("user", user);
            request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
            return;
        }
        
        if (newPassword.length() < 6) {
            request.setAttribute("passwordError", "Password must be at least 6 characters long");
            request.setAttribute("user", user);
            request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
            return;
        }
        
        // Verify current password
        User authenticatedUser = userDAO.authenticateUser(user.getEmail(), currentPassword);
        if (authenticatedUser == null) {
            request.setAttribute("passwordError", "Current password is incorrect");
            request.setAttribute("user", user);
            request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
            return;
        }
        
        if (userDAO.updatePassword(user.getId(), newPassword)) {
            request.setAttribute("passwordSuccess", "Password changed successfully");
        } else {
            request.setAttribute("passwordError", "Failed to change password");
        }
        
        request.setAttribute("user", user);
        request.getRequestDispatcher("/user-profile.jsp").forward(request, response);
    }
}
