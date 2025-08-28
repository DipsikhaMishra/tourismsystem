# Tourism Booking System - Deployment Instructions

## 🚀 Quick Start Guide

### Step 1: Database Setup

#### Option A: Using MySQL Workbench
1. Open MySQL Workbench
2. Connect to your MySQL server
3. Open the file: `rebuild-database.sql`
4. Execute the entire script (this will create all tables with sample data)

#### Option B: Using phpMyAdmin
1. Open phpMyAdmin in your browser
2. Create a new database called `tourism_booking`
3. Go to Import tab
4. Select the file: `rebuild-database.sql`
5. Click "Go" to execute

#### Option C: Manual Database Creation
If you prefer to create the database manually, execute these commands in order:

```sql
-- Create database
CREATE DATABASE IF NOT EXISTS tourism_booking;
USE tourism_booking;

-- Drop existing tables (if any)
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS packages;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS admin;
SET FOREIGN_KEY_CHECKS = 1;

-- Create tables (copy from rebuild-database.sql)
```

### Step 2: Configure Database Connection

Edit `src/main/webapp/WEB-INF/web.xml` and update these parameters if needed:

```xml
<context-param>
    <param-name>db.url</param-name>
    <param-value>jdbc:mysql://localhost:3306/tourism_booking</param-value>
</context-param>
<context-param>
    <param-name>db.username</param-name>
    <param-value>root</param-value>
</context-param>
<context-param>
    <param-name>db.password</param-name>
    <param-value>your_mysql_password</param-value>
</context-param>
```

### Step 3: Deploy to Tomcat

#### Option A: Using IDE (Eclipse/IntelliJ)
1. Right-click project → Run As → Run on Server
2. Select Apache Tomcat
3. Add project to server
4. Start server

#### Option B: Manual WAR Deployment
1. Build the project: `mvn clean package`
2. Copy `target/tourism-booking-system.war` to Tomcat's `webapps` folder
3. Start Tomcat server
4. Access: `http://localhost:8080/tourism-booking-system`

#### Option C: Using Maven Tomcat Plugin
Add to `pom.xml`:
```xml
<plugin>
    <groupId>org.apache.tomcat.maven</groupId>
    <artifactId>tomcat7-maven-plugin</artifactId>
    <version>2.2</version>
    <configuration>
        <port>8080</port>
        <path>/tourism-booking-system</path>
    </configuration>
</plugin>
```

Then run: `mvn tomcat7:run`

### Step 4: Test the Application

1. **Access Test Page**: `http://localhost:8080/tourism-booking-system/test-complete.jsp`
   - This will verify all database connections and functionality

2. **Test User Login**: `http://localhost:8080/tourism-booking-system/login`
   - Email: `john@example.com`
   - Password: `user123`

3. **Test Admin Login**: `http://localhost:8080/tourism-booking-system/admin/login`
   - Username: `admin`
   - Password: `admin123`

4. **Browse Packages**: `http://localhost:8080/tourism-booking-system/packages`

### Step 5: Verify All Features

✅ **User Features:**
- User registration
- User login/logout
- Browse packages
- Search packages
- View package details
- Make bookings
- View booking history

✅ **Admin Features:**
- Admin login
- Admin dashboard
- Manage packages
- View all bookings
- User management

## 🔧 Troubleshooting

### Database Connection Issues
- Verify MySQL server is running
- Check database credentials in `web.xml`
- Ensure `tourism_booking` database exists
- Verify MySQL JDBC driver is in classpath

### Authentication Issues
- Check if sample users exist in database
- Verify BCrypt library is included
- Check server logs for authentication errors

### 404 Errors
- Verify servlet mappings in `web.xml`
- Check if JSP files are in correct locations
- Ensure context path is correct

### 500 Server Errors
- Check Tomcat logs: `logs/catalina.out`
- Verify all dependencies in `pom.xml`
- Check database table structure

## 📋 Default Credentials

**Admin Account:**
- Username: `admin`
- Password: `admin123`

**Test User Account:**
- Email: `john@example.com`
- Password: `user123`

## 🎯 Success Indicators

Your deployment is successful when:
- Test page shows all green checkmarks
- You can login as both user and admin
- Package browsing works
- Booking creation works
- No 500 errors in logs

## 📞 Need Help?

If you encounter issues:
1. Check the test page first: `/test-complete.jsp`
2. Review Tomcat logs
3. Verify database connection
4. Ensure all tables exist with sample data

---

🎉 **Your tourism booking system is now ready for use!**
