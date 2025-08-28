package com.tourism.servlet.admin;

import com.tourism.dao.BookingDAO;
import com.tourism.model.Admin;
import com.tourism.model.Booking;
import com.tourism.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class AdminBookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;
    
    @Override
    public void init() throws ServletException {
        DatabaseConnection.initialize(getServletContext());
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
        
        String action = request.getParameter("action");
        
        if ("approve".equals(action)) {
            handleApproveBooking(request, response);
        } else if ("cancel".equals(action)) {
            handleCancelBooking(request, response);
        } else if ("complete".equals(action)) {
            handleCompleteBooking(request, response);
        } else {
            handleListBookings(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("admin");
        
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("updateStatus".equals(action)) {
            handleUpdateBookingStatus(request, response);
        } else if ("updatePayment".equals(action)) {
            handleUpdatePaymentStatus(request, response);
        }
    }
    
    private void handleListBookings(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Booking> bookings = bookingDAO.getAllBookings();
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("/admin/bookings.jsp").forward(request, response);
    }
    
    private void handleApproveBooking(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String bookingIdStr = request.getParameter("id");
        
        if (bookingIdStr != null && !bookingIdStr.trim().isEmpty()) {
            try {
                int bookingId = Integer.parseInt(bookingIdStr);
                
                if (bookingDAO.updateBookingStatus(bookingId, "CONFIRMED")) {
                    request.setAttribute("success", "Booking approved successfully");
                } else {
                    request.setAttribute("error", "Failed to approve booking");
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid booking ID");
            }
        }
        
        handleListBookings(request, response);
    }
    
    private void handleCancelBooking(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String bookingIdStr = request.getParameter("id");
        
        if (bookingIdStr != null && !bookingIdStr.trim().isEmpty()) {
            try {
                int bookingId = Integer.parseInt(bookingIdStr);
                
                if (bookingDAO.updateBookingStatus(bookingId, "CANCELLED")) {
                    request.setAttribute("success", "Booking cancelled successfully");
                } else {
                    request.setAttribute("error", "Failed to cancel booking");
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid booking ID");
            }
        }
        
        handleListBookings(request, response);
    }
    
    private void handleCompleteBooking(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String bookingIdStr = request.getParameter("id");
        
        if (bookingIdStr != null && !bookingIdStr.trim().isEmpty()) {
            try {
                int bookingId = Integer.parseInt(bookingIdStr);
                
                if (bookingDAO.updateBookingStatus(bookingId, "COMPLETED")) {
                    request.setAttribute("success", "Booking marked as completed");
                } else {
                    request.setAttribute("error", "Failed to complete booking");
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid booking ID");
            }
        }
        
        handleListBookings(request, response);
    }
    
    private void handleUpdateBookingStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String bookingIdStr = request.getParameter("bookingId");
        String status = request.getParameter("status");
        
        if (bookingIdStr != null && !bookingIdStr.trim().isEmpty() && 
            status != null && !status.trim().isEmpty()) {
            
            try {
                int bookingId = Integer.parseInt(bookingIdStr);
                
                if (bookingDAO.updateBookingStatus(bookingId, status)) {
                    request.setAttribute("success", "Booking status updated successfully");
                } else {
                    request.setAttribute("error", "Failed to update booking status");
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid booking ID");
            }
        }
        
        handleListBookings(request, response);
    }
    
    private void handleUpdatePaymentStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String bookingIdStr = request.getParameter("bookingId");
        String paymentStatus = request.getParameter("paymentStatus");
        
        if (bookingIdStr != null && !bookingIdStr.trim().isEmpty() && 
            paymentStatus != null && !paymentStatus.trim().isEmpty()) {
            
            try {
                int bookingId = Integer.parseInt(bookingIdStr);
                
                if (bookingDAO.updatePaymentStatus(bookingId, paymentStatus)) {
                    request.setAttribute("success", "Payment status updated successfully");
                } else {
                    request.setAttribute("error", "Failed to update payment status");
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid booking ID");
            }
        }
        
        handleListBookings(request, response);
    }
}
