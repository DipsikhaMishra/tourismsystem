<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings - Tourism Booking System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        .booking-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .booking-card:hover {
            transform: translateY(-2px);
        }
        .status-badge {
            font-size: 0.8rem;
            padding: 0.4rem 0.8rem;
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
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="fas fa-user"></i> ${sessionScope.userName}
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/profile">Profile</a></li>
                            <li><a class="dropdown-item active" href="${pageContext.request.contextPath}/user/booking?action=history">My Bookings</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Logout</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row mb-4">
            <div class="col-12">
                <h2><i class="fas fa-history"></i> My Bookings</h2>
                <p class="text-muted">View and manage your travel bookings</p>
            </div>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> ${success}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${empty bookings}">
                <div class="text-center py-5">
                    <i class="fas fa-calendar-times fa-5x text-muted mb-3"></i>
                    <h4>No Bookings Found</h4>
                    <p class="text-muted mb-4">You haven't made any bookings yet. Start exploring our amazing packages!</p>
                    <a href="${pageContext.request.contextPath}/packages" class="btn btn-primary">
                        <i class="fas fa-search"></i> Browse Packages
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row">
                    <c:forEach var="booking" items="${bookings}">
                        <div class="col-lg-6 mb-4">
                            <div class="card booking-card h-100">
                                <div class="card-body p-4">
                                    <div class="d-flex justify-content-between align-items-start mb-3">
                                        <h5 class="card-title mb-0">${booking.packageTitle}</h5>
                                        <c:choose>
                                            <c:when test="${booking.status == 'PENDING'}">
                                                <span class="badge bg-warning status-badge">Pending</span>
                                            </c:when>
                                            <c:when test="${booking.status == 'CONFIRMED'}">
                                                <span class="badge bg-success status-badge">Confirmed</span>
                                            </c:when>
                                            <c:when test="${booking.status == 'CANCELLED'}">
                                                <span class="badge bg-danger status-badge">Cancelled</span>
                                            </c:when>
                                            <c:when test="${booking.status == 'COMPLETED'}">
                                                <span class="badge bg-info status-badge">Completed</span>
                                            </c:when>
                                        </c:choose>
                                    </div>

                                    <p class="text-muted mb-2">
                                        <i class="fas fa-map-marker-alt"></i> ${booking.packageLocation}
                                    </p>

                                    <div class="row mb-3">
                                        <div class="col-6">
                                            <small class="text-muted">Booking Date</small>
                                            <div><fmt:formatDate value="${booking.bookingDate}" pattern="dd MMM yyyy"/></div>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">Travel Date</small>
                                            <div><fmt:formatDate value="${booking.travelDate}" pattern="dd MMM yyyy"/></div>
                                        </div>
                                    </div>

                                    <div class="row mb-3">
                                        <div class="col-6">
                                            <small class="text-muted">People</small>
                                            <div><strong>${booking.numberOfPeople}</strong></div>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">Total Amount</small>
                                            <div><strong>₹<fmt:formatNumber value="${booking.totalAmount}" pattern="#,##0"/></strong></div>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <small class="text-muted">Payment Status</small>
                                        <div>
                                            <c:choose>
                                                <c:when test="${booking.paymentStatus == 'PENDING'}">
                                                    <span class="badge bg-warning">Payment Pending</span>
                                                </c:when>
                                                <c:when test="${booking.paymentStatus == 'PAID'}">
                                                    <span class="badge bg-success">Paid</span>
                                                </c:when>
                                                <c:when test="${booking.paymentStatus == 'REFUNDED'}">
                                                    <span class="badge bg-info">Refunded</span>
                                                </c:when>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <c:if test="${not empty booking.paymentMethod}">
                                        <div class="mb-3">
                                            <small class="text-muted">Payment Method</small>
                                            <div>${booking.paymentMethod}</div>
                                        </div>
                                    </c:if>

                                    <c:if test="${not empty booking.specialRequests}">
                                        <div class="mb-3">
                                            <small class="text-muted">Special Requests</small>
                                            <div class="small">${booking.specialRequests}</div>
                                        </div>
                                    </c:if>

                                    <div class="d-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/packages?action=details&id=${booking.packageId}" 
                                           class="btn btn-outline-primary btn-sm">
                                            <i class="fas fa-eye"></i> View Package
                                        </a>
                                        
                                        <c:if test="${booking.status == 'PENDING'}">
                                            <button class="btn btn-outline-danger btn-sm" 
                                                    onclick="cancelBooking(${booking.id})">
                                                <i class="fas fa-times"></i> Cancel
                                            </button>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Cancel Confirmation Modal -->
    <div class="modal fade" id="cancelModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Cancel Booking</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p>Are you sure you want to cancel this booking?</p>
                    <div class="alert alert-warning">
                        <small><i class="fas fa-info-circle"></i> Cancellation charges may apply as per our policy.</small>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Keep Booking</button>
                    <button type="button" class="btn btn-danger" id="confirmCancel">Cancel Booking</button>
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
    <script>
        let bookingToCancel = null;
        
        function cancelBooking(bookingId) {
            bookingToCancel = bookingId;
            const modal = new bootstrap.Modal(document.getElementById('cancelModal'));
            modal.show();
        }
        
        document.getElementById('confirmCancel').addEventListener('click', function() {
            if (bookingToCancel) {
                window.location.href = '${pageContext.request.contextPath}/user/booking?action=cancel&id=' + bookingToCancel;
            }
        });
    </script>
</body>
</html>
