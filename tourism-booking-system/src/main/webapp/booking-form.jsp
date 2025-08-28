<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book ${package.title} - Tourism Booking System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        .booking-container {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 0;
        }
        .booking-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .package-summary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0;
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
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="${pageContext.request.contextPath}/user/profile">
                    <i class="fas fa-user"></i> ${sessionScope.userName}
                </a>
            </div>
        </div>
    </nav>

    <div class="booking-container">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card booking-card">
                        <!-- Package Summary Header -->
                        <div class="package-summary p-4">
                            <div class="row align-items-center">
                                <div class="col-md-8">
                                    <h3 class="mb-1">${package.title}</h3>
                                    <p class="mb-0"><i class="fas fa-map-marker-alt"></i> ${package.location}</p>
                                    <small>${package.duration} Days • ${package.packageType}</small>
                                </div>
                                <div class="col-md-4 text-end">
                                    <h4 class="mb-0">₹<fmt:formatNumber value="${package.price}" pattern="#,##0"/></h4>
                                    <small>per person</small>
                                </div>
                            </div>
                        </div>

                        <div class="card-body p-4">
                            <c:if test="${not empty error}">
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <i class="fas fa-exclamation-triangle"></i> ${error}
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </c:if>

                            <h4 class="mb-4">Booking Details</h4>
                            
                            <form action="${pageContext.request.contextPath}/user/booking" method="post" id="bookingForm">
                                <input type="hidden" name="action" value="create">
                                <input type="hidden" name="packageId" value="${package.id}">
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="travelDate" class="form-label">Travel Date</label>
                                        <input type="date" class="form-control" id="travelDate" name="travelDate" required>
                                        <div class="form-text">Select your preferred travel date</div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="numberOfPeople" class="form-label">Number of People</label>
                                        <select class="form-select" id="numberOfPeople" name="numberOfPeople" required>
                                            <option value="">Select...</option>
                                            <c:forEach begin="1" end="${package.availableSlots > 10 ? 10 : package.availableSlots}" var="i">
                                                <option value="${i}">${i} ${i == 1 ? 'Person' : 'People'}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="paymentMethod" class="form-label">Payment Method</label>
                                    <select class="form-select" id="paymentMethod" name="paymentMethod" required>
                                        <option value="">Select payment method...</option>
                                        <option value="CREDIT_CARD">Credit Card</option>
                                        <option value="DEBIT_CARD">Debit Card</option>
                                        <option value="UPI">UPI</option>
                                        <option value="NET_BANKING">Net Banking</option>
                                        <option value="CASH">Cash</option>
                                    </select>
                                </div>

                                <div class="mb-4">
                                    <label for="specialRequests" class="form-label">Special Requests (Optional)</label>
                                    <textarea class="form-control" id="specialRequests" name="specialRequests" rows="3" 
                                              placeholder="Any special requirements or requests..."></textarea>
                                </div>

                                <!-- Booking Summary -->
                                <div class="card bg-light mb-4">
                                    <div class="card-body">
                                        <h5 class="card-title">Booking Summary</h5>
                                        <div class="row">
                                            <div class="col-sm-8">
                                                <p class="mb-1">Package: <strong>${package.title}</strong></p>
                                                <p class="mb-1">Price per person: <strong>₹<fmt:formatNumber value="${package.price}" pattern="#,##0"/></strong></p>
                                                <p class="mb-1">Number of people: <strong><span id="summaryPeople">-</span></strong></p>
                                            </div>
                                            <div class="col-sm-4 text-end">
                                                <h4 class="text-primary">Total: ₹<span id="totalAmount">0</span></h4>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Terms and Conditions -->
                                <div class="mb-3">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="terms" required>
                                        <label class="form-check-label" for="terms">
                                            I agree to the <a href="#" class="text-decoration-none" data-bs-toggle="modal" data-bs-target="#termsModal">Terms and Conditions</a>
                                        </label>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <a href="${pageContext.request.contextPath}/packages?action=details&id=${package.id}" 
                                           class="btn btn-outline-secondary w-100">
                                            <i class="fas fa-arrow-left"></i> Back to Package
                                        </a>
                                    </div>
                                    <div class="col-md-6">
                                        <button type="submit" class="btn btn-primary w-100">
                                            <i class="fas fa-credit-card"></i> Confirm Booking
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Terms Modal -->
    <div class="modal fade" id="termsModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Terms and Conditions</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <h6>Booking Terms</h6>
                    <ul>
                        <li>All bookings are subject to availability</li>
                        <li>Payment must be completed within 24 hours of booking</li>
                        <li>Cancellation charges may apply as per our policy</li>
                        <li>Travel dates are subject to weather conditions</li>
                    </ul>
                    <h6>Cancellation Policy</h6>
                    <ul>
                        <li>Free cancellation up to 7 days before travel</li>
                        <li>50% refund for cancellations 3-7 days before travel</li>
                        <li>No refund for cancellations within 3 days of travel</li>
                    </ul>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const packagePrice = ${package.price};
        
        // Set minimum date to today
        document.getElementById('travelDate').min = new Date().toISOString().split('T')[0];
        
        // Calculate total amount
        function updateTotal() {
            const numberOfPeople = document.getElementById('numberOfPeople').value;
            const summaryPeople = document.getElementById('summaryPeople');
            const totalAmount = document.getElementById('totalAmount');
            
            if (numberOfPeople) {
                const total = packagePrice * parseInt(numberOfPeople);
                summaryPeople.textContent = numberOfPeople;
                totalAmount.textContent = total.toLocaleString('en-IN');
            } else {
                summaryPeople.textContent = '-';
                totalAmount.textContent = '0';
            }
        }
        
        document.getElementById('numberOfPeople').addEventListener('change', updateTotal);
        
        // Form validation
        document.getElementById('bookingForm').addEventListener('submit', function(e) {
            const travelDate = new Date(document.getElementById('travelDate').value);
            const today = new Date();
            today.setHours(0, 0, 0, 0);
            
            if (travelDate < today) {
                e.preventDefault();
                alert('Travel date cannot be in the past');
                return;
            }
            
            const numberOfPeople = document.getElementById('numberOfPeople').value;
            if (!numberOfPeople || numberOfPeople < 1) {
                e.preventDefault();
                alert('Please select number of people');
                return;
            }
            
            if (!document.getElementById('terms').checked) {
                e.preventDefault();
                alert('Please accept the terms and conditions');
                return;
            }
        });
    </script>
</body>
</html>
