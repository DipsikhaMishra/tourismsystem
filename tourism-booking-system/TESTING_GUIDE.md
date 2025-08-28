# Booking System Testing Guide

## Testing the 500 Error Fix

### Step 1: Test Database Connection
1. Start your application server (Tomcat/Eclipse)
2. Navigate to: `http://localhost:8080/tourism-booking-system/test-db.jsp`
3. This will show you the database connection status and any issues

### Step 2: Test Booking Functionality
1. Login to the application with test credentials:
   - Email: `john@example.com`
   - Password: `user123`

2. Navigate to packages and select one to book
3. Fill out the booking form with:
   - Travel Date: Any future date
   - Number of People: 1-2
   - Payment Method: Any option
   - Accept terms and conditions

4. Click "Confirm Booking"

### Expected Results After Fix:
- **Before Fix**: 500 Internal Server Error
- **After Fix**: Either successful booking or clear error message with details

### Debugging Information:
- Check application server console logs for detailed error messages
- The enhanced error handling will show specific database issues
- Look for messages starting with ✅ (success) or ❌ (error)

### Common Issues and Solutions:

#### Database Connection Issues:
```
Error: Database connection failed
Solution: 
1. Start MySQL service: `net start mysql`
2. Create database: `CREATE DATABASE tourism_booking;`
3. Run schema.sql to create tables
```

#### Authentication Issues:
```
Error: Access denied for user
Solution: Update web.xml with correct database credentials
```

#### Missing Tables:
```
Error: Table 'tourism_booking.bookings' doesn't exist
Solution: Run the database/schema.sql file
```

### Quick Database Setup (if needed):
```sql
-- Connect to MySQL
mysql -u root -p

-- Create database
CREATE DATABASE tourism_booking;
USE tourism_booking;

-- Run the schema file
SOURCE C:/Users/91790/Desktop/tourism-booking-system/database/schema.sql;
```

### Verification Steps:
1. Database test page shows all green checkmarks
2. Booking form submits without 500 error
3. Success message appears or clear error with solution
4. Booking appears in "My Bookings" section
