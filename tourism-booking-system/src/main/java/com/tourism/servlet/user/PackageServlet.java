package com.tourism.servlet.user;

import com.tourism.dao.PackageDAO;
import com.tourism.model.Package;
import com.tourism.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class PackageServlet extends HttpServlet {
    private PackageDAO packageDAO;
    
    @Override
    public void init() throws ServletException {
        DatabaseConnection.initialize(getServletContext());
        packageDAO = new PackageDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("search".equals(action)) {
            handleSearch(request, response);
        } else if ("details".equals(action)) {
            handlePackageDetails(request, response);
        } else {
            handleListPackages(request, response);
        }
    }
    
    private void handleListPackages(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("🔍 PackageServlet.handleListPackages() - Starting to fetch packages");
        
        List<Package> packages = packageDAO.getAllPackages();
        
        System.out.println("📦 Retrieved " + (packages != null ? packages.size() : 0) + " packages");
        
        request.setAttribute("packages", packages);
        
        System.out.println("🚀 Forwarding to /packages.jsp");
        request.getRequestDispatcher("/packages.jsp").forward(request, response);
    }
    
    private void handleSearch(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String location = request.getParameter("location");
        String packageType = request.getParameter("packageType");
        String minPriceStr = request.getParameter("minPrice");
        String maxPriceStr = request.getParameter("maxPrice");
        
        Double minPrice = null;
        Double maxPrice = null;
        
        try {
            if (minPriceStr != null && !minPriceStr.trim().isEmpty()) {
                minPrice = Double.parseDouble(minPriceStr);
            }
            if (maxPriceStr != null && !maxPriceStr.trim().isEmpty()) {
                maxPrice = Double.parseDouble(maxPriceStr);
            }
        } catch (NumberFormatException e) {
            // Invalid price format, ignore
        }
        
        List<Package> packages = packageDAO.searchPackages(location, packageType, minPrice, maxPrice);
        
        request.setAttribute("packages", packages);
        request.setAttribute("searchLocation", location);
        request.setAttribute("searchPackageType", packageType);
        request.setAttribute("searchMinPrice", minPriceStr);
        request.setAttribute("searchMaxPrice", maxPriceStr);
        
        request.getRequestDispatcher("/packages.jsp").forward(request, response);
    }
    
    private void handlePackageDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String packageIdStr = request.getParameter("id");
        
        if (packageIdStr == null || packageIdStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/packages");
            return;
        }
        
        try {
            int packageId = Integer.parseInt(packageIdStr);
            Package pkg = packageDAO.getPackageById(packageId);
            
            if (pkg != null) {
                request.setAttribute("package", pkg);
                request.getRequestDispatcher("/package-details.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/packages");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/packages");
        }
    }
}
