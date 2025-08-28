package com.tourism.servlet.admin;

import com.tourism.dao.PackageDAO;
import com.tourism.model.Admin;
import com.tourism.model.Package;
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

public class AdminPackageServlet extends HttpServlet {
    private PackageDAO packageDAO;
    
    @Override
    public void init() throws ServletException {
        DatabaseConnection.initialize(getServletContext());
        packageDAO = new PackageDAO();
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
        
        if ("edit".equals(action)) {
            handleEditPackage(request, response);
        } else if ("delete".equals(action)) {
            handleDeletePackage(request, response);
        } else {
            handleListPackages(request, response);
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
        
        if ("add".equals(action)) {
            handleAddPackage(request, response);
        } else if ("update".equals(action)) {
            handleUpdatePackage(request, response);
        }
    }
    
    private void handleListPackages(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Package> packages = packageDAO.getAllPackages();
        request.setAttribute("packages", packages);
        request.getRequestDispatcher("/admin/packages.jsp").forward(request, response);
    }
    
    private void handleEditPackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String packageIdStr = request.getParameter("id");
        
        if (packageIdStr != null && !packageIdStr.trim().isEmpty()) {
            try {
                int packageId = Integer.parseInt(packageIdStr);
                Package pkg = packageDAO.getPackageById(packageId);
                
                if (pkg != null) {
                    request.setAttribute("package", pkg);
                    request.setAttribute("editMode", true);
                }
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid package ID");
            }
        }
        
        request.getRequestDispatcher("/admin/package-form.jsp").forward(request, response);
    }
    
    private void handleAddPackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Package pkg = createPackageFromRequest(request);
            
            if (packageDAO.addPackage(pkg)) {
                request.setAttribute("success", "Package added successfully");
            } else {
                request.setAttribute("error", "Failed to add package");
            }
            
        } catch (Exception e) {
            request.setAttribute("error", "Invalid input: " + e.getMessage());
        }
        
        handleListPackages(request, response);
    }
    
    private void handleUpdatePackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            String packageIdStr = request.getParameter("id");
            int packageId = Integer.parseInt(packageIdStr);
            
            Package pkg = createPackageFromRequest(request);
            pkg.setId(packageId);
            
            if (packageDAO.updatePackage(pkg)) {
                request.setAttribute("success", "Package updated successfully");
            } else {
                request.setAttribute("error", "Failed to update package");
            }
            
        } catch (Exception e) {
            request.setAttribute("error", "Invalid input: " + e.getMessage());
        }
        
        handleListPackages(request, response);
    }
    
    private void handleDeletePackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String packageIdStr = request.getParameter("id");
        
        if (packageIdStr != null && !packageIdStr.trim().isEmpty()) {
            try {
                int packageId = Integer.parseInt(packageIdStr);
                
                if (packageDAO.deletePackage(packageId)) {
                    request.setAttribute("success", "Package deleted successfully");
                } else {
                    request.setAttribute("error", "Failed to delete package");
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid package ID");
            }
        }
        
        handleListPackages(request, response);
    }
    
    private Package createPackageFromRequest(HttpServletRequest request) throws ParseException {
        String title = request.getParameter("title");
        String location = request.getParameter("location");
        String priceStr = request.getParameter("price");
        String durationStr = request.getParameter("duration");
        String description = request.getParameter("description");
        String imageUrl = request.getParameter("imageUrl");
        String packageType = request.getParameter("packageType");
        String maxCapacityStr = request.getParameter("maxCapacity");
        String availableSlotsStr = request.getParameter("availableSlots");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        
        if (title == null || title.trim().isEmpty() ||
            location == null || location.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty() ||
            durationStr == null || durationStr.trim().isEmpty()) {
            throw new IllegalArgumentException("Required fields are missing");
        }
        
        BigDecimal price = new BigDecimal(priceStr);
        int duration = Integer.parseInt(durationStr);
        int maxCapacity = maxCapacityStr != null && !maxCapacityStr.trim().isEmpty() ? 
                         Integer.parseInt(maxCapacityStr) : 50;
        int availableSlots = availableSlotsStr != null && !availableSlotsStr.trim().isEmpty() ? 
                            Integer.parseInt(availableSlotsStr) : maxCapacity;
        
        Package pkg = new Package(title.trim(), location.trim(), price, duration, 
                                 description, imageUrl, packageType);
        pkg.setMaxCapacity(maxCapacity);
        pkg.setAvailableSlots(availableSlots);
        
        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            pkg.setStartDate(new Date(sdf.parse(startDateStr).getTime()));
        }
        
        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            pkg.setEndDate(new Date(sdf.parse(endDateStr).getTime()));
        }
        
        return pkg;
    }
}
