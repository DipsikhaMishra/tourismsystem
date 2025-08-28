# Quick Deployment Steps for Tourism Booking System

## Current Issue: 404 Error
The application is not deployed to Tomcat, causing the 404 error.

## Solution Steps:

### Step 1: Database Setup (REQUIRED FIRST)
1. Open MySQL Workbench or command line
2. Run this command to create database and insert packages:
   ```sql
   source c:\Users\91790\Desktop\tourism-booking-system\insert-10-packages.sql
   ```
   OR manually execute the SQL file content

### Step 2: Deploy Application

#### Option A: Using IDE (Eclipse/IntelliJ) - EASIEST
1. Import project into your IDE
2. Right-click project → "Run As" → "Run on Server"
3. Select Tomcat server
4. Application will be available at: http://localhost:8080/tourism-booking-system/

#### Option B: Manual Deployment
1. Build the project in your IDE (Build → Build Project)
2. Find the generated WAR file in target/ folder
3. Copy WAR file to Tomcat webapps folder
4. Start Tomcat server

### Step 3: Test Application
1. Open: http://localhost:8080/tourism-booking-system/
2. Test packages page: http://localhost:8080/tourism-booking-system/packages
3. Use test page: http://localhost:8080/tourism-booking-system/test-packages.jsp

### Default Credentials:
- **Admin**: username=admin, password=admin123
- **User**: email=john@example.com, password=user123

## Troubleshooting:
- If still 404: Check Tomcat is running and application is deployed
- If packages empty: Run the database setup step first
- If database errors: Check MySQL is running and credentials in web.xml
