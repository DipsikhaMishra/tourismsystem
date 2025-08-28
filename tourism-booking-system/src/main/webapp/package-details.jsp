<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${requestScope['package'].title} - Tourism Booking System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        .package-hero {
            height: 400px;
            background-size: cover;
            background-position: center;
            position: relative;
            border-radius: 15px;
            overflow: hidden;
        }
        .package-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(45deg, rgba(0,0,0,0.6), rgba(0,0,0,0.3));
        }
        .hero-content {
            position: absolute;
            bottom: 30px;
            left: 30px;
            color: white;
            z-index: 2;
        }
        .booking-card {
            position: sticky;
            top: 20px;
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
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
                        <a class="nav-link" href="${pageContext.request.contextPath}/packages">Packages</a>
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

    <div class="container py-5">
        <div class="row mb-4">
            <div class="col-12">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Home</a></li>
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/packages">Packages</a></li>
                        <li class="breadcrumb-item active">${requestScope['package'].title}</li>
                    </ol>
                </nav>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-8">
                <!-- Package Hero Image -->
                <div class="package-hero mb-4" style="background-image: url('${not empty requestScope['package'].imageUrl ? requestScope['package'].imageUrl : 'https://via.placeholder.com/800x400?text=No+Image'}');">
                    <div class="hero-content">
                        <h1 class="display-5 mb-2">${requestScope['package'].title}</h1>
                        <p class="lead mb-0">
                            <i class="fas fa-map-marker-alt"></i> ${requestScope['package'].location}
                        </p>
                    </div>
                </div>

                <!-- Package Details -->
                <div class="card border-0 shadow mb-4">
                    <div class="card-body p-4">
                        <h3 class="mb-3">Package Overview</h3>
                        <p class="lead">${requestScope['package'].description}</p>
                        
                        <div class="row mt-4">
                            <div class="col-md-3 mb-3">
                                <div class="text-center p-3 bg-light rounded">
                                    <i class="fas fa-calendar-alt fa-2x text-primary mb-2"></i>
                                    <h6>Duration</h6>
                                    <strong>${requestScope['package'].duration} Days</strong>
                                </div>
                            </div>
                            <div class="col-md-3 mb-3">
                                <div class="text-center p-3 bg-light rounded">
                                    <i class="fas fa-tag fa-2x text-success mb-2"></i>
                                    <h6>Type</h6>
                                    <strong>${requestScope['package'].packageType}</strong>
                                </div>
                            </div>
                            <div class="col-md-3 mb-3">
                                <div class="text-center p-3 bg-light rounded">
                                    <i class="fas fa-users fa-2x text-warning mb-2"></i>
                                    <h6>Max Capacity</h6>
                                    <strong>${requestScope['package'].maxCapacity}</strong>
                                </div>
                            </div>
                            <div class="col-md-3 mb-3">
                                <div class="text-center p-3 bg-light rounded">
                                    <i class="fas fa-check-circle fa-2x text-info mb-2"></i>
                                    <h6>Available</h6>
                                    <strong>${requestScope['package'].availableSlots}</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Package Dates -->
                <c:if test="${not empty requestScope['package'].startDate || not empty requestScope['package'].endDate}">
                    <div class="card border-0 shadow mb-4">
                        <div class="card-body p-4">
                            <h4 class="mb-3">Package Dates</h4>
                            <div class="row">
                                <c:if test="${not empty requestScope['package'].startDate}">
                                    <div class="col-md-6">
                                        <p><strong>Start Date:</strong> <fmt:formatDate value="${requestScope['package'].startDate}" pattern="dd MMM yyyy"/></p>
                                    </div>
                                </c:if>
                                <c:if test="${not empty requestScope['package'].endDate}">
                                    <div class="col-md-6">
                                        <p><strong>End Date:</strong> <fmt:formatDate value="${requestScope['package'].endDate}" pattern="dd MMM yyyy"/></p>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:if>

                <!-- What's Included -->
                <div class="card border-0 shadow">
                    <div class="card-body p-4">
                        <h4 class="mb-3">What's Included</h4>
                        <div class="row">
                            <div class="col-md-6">
                                <ul class="list-unstyled">
                                    <li class="mb-2"><i class="fas fa-check text-success me-2"></i> Accommodation</li>
                                    <li class="mb-2"><i class="fas fa-check text-success me-2"></i> Transportation</li>
                                    <li class="mb-2"><i class="fas fa-check text-success me-2"></i> Meals as per itinerary</li>
                                    <li class="mb-2"><i class="fas fa-check text-success me-2"></i> Professional guide</li>
                                </ul>
                            </div>
                            <div class="col-md-6">
                                <ul class="list-unstyled">
                                    <li class="mb-2"><i class="fas fa-check text-success me-2"></i> Entry tickets</li>
                                    <li class="mb-2"><i class="fas fa-check text-success me-2"></i> Travel insurance</li>
                                    <li class="mb-2"><i class="fas fa-times text-danger me-2"></i> Personal expenses</li>
                                    <li class="mb-2"><i class="fas fa-times text-danger me-2"></i> Tips and gratuities</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Booking Sidebar -->
            <div class="col-lg-4">
                <div class="card booking-card">
                    <div class="card-body p-4">
                        <div class="text-center mb-4">
                            <h3 class="text-primary mb-0">₹<fmt:formatNumber value="${requestScope['package'].price}" pattern="#,##0"/></h3>
                            <small class="text-muted">per person</small>
                        </div>

                        <c:choose>
                            <c:when test="${requestScope['package'].availableSlots > 0}">
                                <div class="alert alert-success text-center">
                                    <i class="fas fa-check-circle"></i> Available for booking
                                </div>
                                
                                <c:choose>
                                    <c:when test="${sessionScope.user != null}">
                                        <div class="d-grid">
                                            <a href="${pageContext.request.contextPath}/user/booking?action=book&packageId=${requestScope['package'].id}" 
                                               class="btn btn-primary btn-lg">
                                                <i class="fas fa-shopping-cart"></i> Book Now
                                            </a>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="alert alert-info text-center">
                                            <p class="mb-2">Please login to book this package</p>
                                            <a href="${pageContext.request.contextPath}/login" class="btn btn-primary btn-sm">
                                                <i class="fas fa-sign-in-alt"></i> Login
                                            </a>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-danger text-center">
                                    <i class="fas fa-times-circle"></i> Fully booked
                                </div>
                                <div class="d-grid">
                                    <button class="btn btn-secondary btn-lg" disabled>
                                        <i class="fas fa-times"></i> Not Available
                                    </button>
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <hr>

                        <div class="contact-info">
                            <h6 class="mb-3">Need Help?</h6>
                            <p class="small text-muted mb-2">
                                <i class="fas fa-phone"></i> Call us: +91 9876543210
                            </p>
                            <p class="small text-muted mb-2">
                                <i class="fas fa-envelope"></i> Email: info@tourism.com
                            </p>
                            <p class="small text-muted">
                                <i class="fas fa-clock"></i> Available 24/7
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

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
