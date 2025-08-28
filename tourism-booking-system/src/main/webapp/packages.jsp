<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tour Packages - Tourism Booking System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        .package-card {
            transition: transform 0.3s, box-shadow 0.3s;
            border: none;
            border-radius: 15px;
            overflow: hidden;
        }
        .package-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }
        .package-image {
            height: 200px;
            object-fit: cover;
        }
        .search-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
        }
        .filter-card {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border: none;
            border-radius: 15px;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">
                <i class="fas fa-plane"></i> Tourism Booking
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/packages">Packages</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <c:choose>
                        <c:when test="${sessionScope.user != null}">
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                                    <i class="fas fa-user"></i> ${sessionScope.userName}
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/profile">Profile</a></li>
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/booking?action=history">My Bookings</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Logout</a></li>
                                </ul>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/login">Login</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/register">Register</a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Search Section -->
    <section class="search-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-10">
                    <div class="card filter-card">
                        <div class="card-body p-4">
                            <h4 class="text-center mb-4 text-white">
                                <i class="fas fa-search"></i> Find Your Perfect Trip
                            </h4>
                            <form action="${pageContext.request.contextPath}/packages" method="get">
                                <input type="hidden" name="action" value="search">
                                <div class="row g-3">
                                    <div class="col-md-3">
                                        <label class="form-label text-white">Destination</label>
                                        <input type="text" class="form-control" name="location" 
                                               placeholder="Enter destination" value="${searchLocation}">
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label text-white">Package Type</label>
                                        <select class="form-select" name="packageType">
                                            <option value="">All Types</option>
                                            <option value="CULTURAL" ${searchPackageType == 'CULTURAL' ? 'selected' : ''}>Cultural</option>
                                            <option value="ADVENTURE" ${searchPackageType == 'ADVENTURE' ? 'selected' : ''}>Adventure</option>
                                            <option value="BEACH" ${searchPackageType == 'BEACH' ? 'selected' : ''}>Beach</option>
                                            <option value="NATURE" ${searchPackageType == 'NATURE' ? 'selected' : ''}>Nature</option>
                                        </select>
                                    </div>
                                    <div class="col-md-2">
                                        <label class="form-label text-white">Min Price</label>
                                        <input type="number" class="form-control" name="minPrice" 
                                               placeholder="₹0" value="${searchMinPrice}">
                                    </div>
                                    <div class="col-md-2">
                                        <label class="form-label text-white">Max Price</label>
                                        <input type="number" class="form-control" name="maxPrice" 
                                               placeholder="₹100000" value="${searchMaxPrice}">
                                    </div>
                                    <div class="col-md-2 d-flex align-items-end">
                                        <button type="submit" class="btn btn-light w-100">
                                            <i class="fas fa-search"></i> Search
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Packages Section -->
    <section class="py-5">
        <div class="container">
            <div class="row mb-4">
                <div class="col-lg-12">
                    <h2 class="text-center mb-4">Available Tour Packages</h2>
                    <c:if test="${not empty packages}">
                        <p class="text-center text-muted">Found ${packages.size()} package(s)</p>
                    </c:if>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty packages}">
                    <div class="row">
                        <div class="col-12 text-center">
                            <i class="fas fa-search fa-5x text-muted mb-3"></i>
                            <h4>No packages found</h4>
                            <p class="text-muted">Try adjusting your search criteria</p>
                            <a href="${pageContext.request.contextPath}/packages" class="btn btn-primary">
                                <i class="fas fa-refresh"></i> View All Packages
                            </a>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row">
                        <c:forEach var="pkg" items="${packages}">
                            <div class="col-lg-4 col-md-6 mb-4">
                                <div class="card package-card h-100 shadow">
                                    <img src="${not empty pkg.imageUrl ? pkg.imageUrl : 'https://via.placeholder.com/400x200?text=No+Image'}" 
                                         class="card-img-top package-image" alt="${pkg.title}">
                                    <div class="card-body d-flex flex-column">
                                        <h5 class="card-title">${pkg.title}</h5>
                                        <p class="text-muted mb-2">
                                            <i class="fas fa-map-marker-alt"></i> ${pkg.location}
                                        </p>
                                        <p class="card-text flex-grow-1">${pkg.description}</p>
                                        
                                        <div class="package-details mb-3">
                                            <div class="row text-center">
                                                <div class="col-4">
                                                    <small class="text-muted">Duration</small>
                                                    <div><strong>${pkg.duration} Days</strong></div>
                                                </div>
                                                <div class="col-4">
                                                    <small class="text-muted">Type</small>
                                                    <div><span class="badge bg-secondary">${pkg.packageType}</span></div>
                                                </div>
                                                <div class="col-4">
                                                    <small class="text-muted">Available</small>
                                                    <div><strong>${pkg.availableSlots}</strong></div>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <h4 class="text-primary mb-0">
                                                    ₹<fmt:formatNumber value="${pkg.price}" pattern="#,##0"/>
                                                </h4>
                                                <small class="text-muted">per person</small>
                                            </div>
                                            <div>
                                                <a href="${pageContext.request.contextPath}/packages?action=details&id=${pkg.id}" 
                                                   class="btn btn-outline-primary btn-sm me-2">
                                                    <i class="fas fa-eye"></i> View
                                                </a>
                                                <c:choose>
                                                    <c:when test="${pkg.availableSlots > 0}">
                                                        <a href="${pageContext.request.contextPath}/user/booking?action=book&packageId=${pkg.id}" 
                                                           class="btn btn-primary btn-sm">
                                                            <i class="fas fa-shopping-cart"></i> Book
                                                        </a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <button class="btn btn-secondary btn-sm" disabled>
                                                            <i class="fas fa-times"></i> Full
                                                        </button>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4 mt-5">
        <div class="container">
            <div class="row">
                <div class="col-lg-6">
                    <h5><i class="fas fa-plane"></i> Tourism Booking System</h5>
                    <p>Your trusted partner for amazing travel experiences.</p>
                </div>
                <div class="col-lg-6 text-end">
                    <p>&copy; 2024 Tourism Booking System. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
