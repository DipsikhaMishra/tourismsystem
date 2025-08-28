package com.tourism.servlet.admin;

import com.tourism.dao.AdminDAO;
import com.tourism.dao.BookingDAO;
import com.tourism.dao.UserDAO;
import com.tourism.model.Admin;
import com.tourism.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AdminDashboardServlet extends HttpServlet {
    private AdminDAO adminDAO;
    private BookingDAO bookingDAO;
    
    @Override
    public void init() throws ServletException {
        DatabaseConnection.initialize(getServletContext());
        adminDAO = new AdminDAO();
        bookingDAO = new BookingDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("admin");
        
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }
        
        // Get dashboard statistics
        int totalUsers = adminDAO.getTotalUsers();
        int totalPackages = adminDAO.getTotalPackages();
        int totalBookings = bookingDAO.getTotalBookings();
        double totalRevenue = bookingDAO.getTotalRevenue();
        
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalPackages", totalPackages);
        request.setAttribute("totalBookings", totalBookings);
        request.setAttribute("totalRevenue", totalRevenue);
        
        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}
