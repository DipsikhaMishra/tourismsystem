@echo off
echo ========================================
echo Tourism Booking System - Deployment
echo ========================================

echo.
echo Step 1: Checking Java installation...
java -version
if %errorlevel% neq 0 (
    echo ERROR: Java not found. Please install Java 8 or higher.
    pause
    exit /b 1
)

echo.
echo Step 2: Checking Maven installation...
call mvn -version
if %errorlevel% neq 0 (
    echo WARNING: Maven not found. You'll need to build manually.
    echo Please install Maven or use your IDE to build the project.
) else (
    echo Building project with Maven...
    call mvn clean compile
    if %errorlevel% neq 0 (
        echo ERROR: Build failed. Please check for compilation errors.
        pause
        exit /b 1
    )
    
    echo Creating WAR file...
    call mvn package
    if %errorlevel% neq 0 (
        echo ERROR: WAR creation failed.
        pause
        exit /b 1
    )
)

echo.
echo Step 3: Deployment Instructions
echo ================================
echo.
echo MANUAL STEPS REQUIRED:
echo.
echo 1. DATABASE SETUP:
echo    - Open MySQL Workbench or phpMyAdmin
echo    - Execute the file: rebuild-database.sql
echo    - This will create all tables with sample data
echo.
echo 2. TOMCAT DEPLOYMENT:
echo    - Copy target\tourism-booking-system.war to Tomcat webapps folder
echo    - OR use your IDE to deploy to Tomcat server
echo    - Start Tomcat server
echo.
echo 3. TEST THE APPLICATION:
echo    - Open: http://localhost:8080/tourism-booking-system/test-complete.jsp
echo    - This will verify all functionality
echo.
echo 4. DEFAULT CREDENTIALS:
echo    Admin: username=admin, password=admin123
echo    User:  email=john@example.com, password=user123
echo.
echo ========================================
echo Deployment script completed!
echo Please follow the manual steps above.
echo ========================================

pause
