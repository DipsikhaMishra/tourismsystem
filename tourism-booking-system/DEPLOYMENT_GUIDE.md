# Tourism Booking System - Deployment Guide

## Prerequisites
- Java 11+ (Currently detected: Java 24)
- Apache Maven 3.6+
- MySQL 8.0+
- Apache Tomcat 9.0+

## Quick Setup

### 1. Install Maven
Download and install Apache Maven from https://maven.apache.org/download.cgi
Add Maven to your system PATH.

### 2. Database Setup
```sql
-- Run the following command in MySQL:
mysql -u root -p < database/schema.sql
```

### 3. Configure Database
Update database credentials in `src/main/webapp/WEB-INF/web.xml`:
- Default username: `root`
- Default password: `root`
- Database: `tourism_booking`

### 4. Build and Deploy

#### Option A: Using Maven Tomcat Plugin
```bash
mvn clean compile
mvn tomcat7:run
```
Access at: http://localhost:8080/tourism

#### Option B: Manual WAR Deployment
```bash
mvn clean package
```
Copy `target/tourism-booking-system.war` to Tomcat's `webapps` directory.

## Default Login Credentials

### Admin Access
- URL: http://localhost:8080/tourism/admin/login
- Username: `admin`
- Password: `admin123`

### Sample User
- Email: `john@example.com`
- Password: `user123`

## Project Status: ✅ COMPLETE

All components have been implemented and properly structured:
- ✅ Java backend with Servlets and JSP
- ✅ MySQL database schema with sample data
- ✅ User authentication and session management
- ✅ Admin panel for package and booking management
- ✅ Responsive Bootstrap UI
- ✅ Error handling and proper project structure
- ✅ Maven configuration for easy deployment
