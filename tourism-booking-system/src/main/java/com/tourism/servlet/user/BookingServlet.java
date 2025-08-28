package com.tourism.servlet.user;

import com.tourism.dao.BookingDAO;
import com.tourism.dao.PackageDAO;
import com.tourism.model.Booking;
import com.tourism.model.Package;
import com.tourism.model.User;
import com.tourism.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

public class BookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;
    private PackageDAO packageDAO;
    
    @Override
    public void init() throws ServletException {
        DatabaseConnection.initialize(getServletContext());
        bookingDAO = new BookingDAO();
        packageDAO = new PackageDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("history".equals(action)) {
            handleBookingHistory(request, response);
        } else if ("cancel".equals(action)) {
            handleCancelBooking(request, response);
        } else if ("book".equals(action)) {
            handleBookingForm(request, response);
        } else {
            handleBookingHistory(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("create".equals(action)) {
            handleCreateBooking(request, response);
        }
    }
    
    private void handleBookingForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String packageIdStr = request.getParameter("packageId");
        
        if (packageIdStr == null || packageIdStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/packages");
            return;
        }
        
        try {
            int packageId = Integer.parseInt(packageIdStr);
            Package pkg = packageDAO.getPackageById(packageId);
            
            if (pkg != null && pkg.getAvailableSlots() > 0) {
                request.setAttribute("package", pkg);
                request.getRequestDispatcher("/booking-form.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Package not available or fully booked");
                response.sendRedirect(request.getContextPath() + "/packages");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/packages");
        }
    }
    
    private void handleCreateBooking(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String packageIdStr = request.getParameter("packageId");
        String travelDateStr = request.getParameter("travelDate");
        String numberOfPeopleStr = request.getParameter("numberOfPeople");
        String paymentMethod = request.getParameter("paymentMethod");
        String specialRequests = request.getParameter("specialRequests");
        
        try {
            int packageId = Integer.parseInt(packageIdStr);
            int numberOfPeople = Integer.parseInt(numberOfPeopleStr);
            
            Package pkg = packageDAO.getPackageById(packageId);
            if (pkg == null) {
                request.setAttribute("error", "Package not found");
                response.sendRedirect(request.getContextPath() + "/packages");
                return;
            }
            
            if (pkg.getAvailableSlots() < numberOfPeople) {
                request.setAttribute("error", "Not enough available slots");
                request.setAttribute("package", pkg);
                request.getRequestDispatcher("/booking-form.jsp").forward(request, response);
                return;
            }
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date travelDate = new Date(sdf.parse(travelDateStr).getTime());
            
            BigDecimal totalAmount = pkg.getPrice().multiply(new BigDecimal(numberOfPeople));
            
            Booking booking = new Booking(user.getId(), packageId, travelDate, 
                                        numberOfPeople, totalAmount, paymentMethod);
            booking.setSpecialRequests(specialRequests);
            
            if (bookingDAO.createBooking(booking)) {
                packageDAO.updateAvailableSlots(packageId, numberOfPeople);
                session.setAttribute("success", "Booking created successfully! Your booking has been confirmed.");
                response.sendRedirect(request.getContextPath() + "/user/booking?action=history");
            } else {
                request.setAttribute("error", "Booking failed. Please try again.");
                request.setAttribute("package", pkg);
                request.getRequestDispatcher("/booking-form.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException | ParseException e) {
            System.err.println("Error in booking creation: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Invalid input data: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/packages");
        } catch (Exception e) {
            System.err.println("Unexpected error in booking creation: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "An unexpected error occurred. Please try again.");
            response.sendRedirect(request.getContextPath() + "/packages");
        }
    }
    
    private void handleBookingHistory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        List<Booking> bookings = bookingDAO.getBookingsByUserId(user.getId());
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("/booking-history.jsp").forward(request, response);
    }
    
    private void handleCancelBooking(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String bookingIdStr = request.getParameter("id");
        
        try {
            int bookingId = Integer.parseInt(bookingIdStr);
            
            if (bookingDAO.cancelBooking(bookingId, user.getId())) {
                request.setAttribute("success", "Booking cancelled successfully");
            } else {
                request.setAttribute("error", "Unable to cancel booking");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid booking ID");
        }
        
        handleBookingHistory(request, response);
    }
}
