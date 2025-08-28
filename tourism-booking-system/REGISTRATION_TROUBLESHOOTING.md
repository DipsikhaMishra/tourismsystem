# Registration Failure - Troubleshooting Guide

## Common Causes & Solutions

### 1. Database Connection Issues
**Most likely cause of registration failure**

**Check if MySQL is running:**
```bash
# Windows
net start mysql
# or
services.msc (look for MySQL service)
```

**Verify database exists:**
```sql
mysql -u root -p
SHOW DATABASES;
USE tourism_booking;
SHOW TABLES;
```

**If database doesn't exist, create it:**
```bash
mysql -u root -p < database/schema.sql
```

### 2. Database Credentials
Check `src/main/webapp/WEB-INF/web.xml` lines 21-26:
```xml
<context-param>
    <param-name>db.username</param-name>
    <param-value>root</param-value>  <!-- Update if different -->
</context-param>
<context-param>
    <param-name>db.password</param-name>
    <param-value>root</param-value>  <!-- Update if different -->
</context-param>
```

### 3. Test Database Connection
Run the database test utility:
```bash
# Compile and run test
javac -cp "target/classes:lib/*" src/main/java/com/tourism/util/DatabaseTestUtil.java
java -cp "target/classes:lib/*" com.tourism.util.DatabaseTestUtil
```

### 4. Check Server Logs
Look for error messages in:
- Tomcat logs: `logs/catalina.out`
- Application console output
- Browser developer console (F12)

### 5. Verify Form Data
Check if all required fields are filled:
- Full Name
- Email Address
- Phone Number
- Password (min 6 characters)
- Confirm Password (must match)
- Terms & Conditions checkbox

### 6. MySQL Driver Issues
Ensure MySQL connector is in classpath:
- Check `pom.xml` has mysql-connector-java dependency
- Run `mvn clean compile` to download dependencies

### 7. Port Conflicts
Default MySQL port is 3306. If using different port, update web.xml:
```xml
<param-value>jdbc:mysql://localhost:3307/tourism_booking</param-value>
```

## Quick Fix Commands

```bash
# 1. Restart MySQL
net stop mysql
net start mysql

# 2. Recreate database
mysql -u root -p -e "DROP DATABASE IF EXISTS tourism_booking; CREATE DATABASE tourism_booking;"
mysql -u root -p tourism_booking < database/schema.sql

# 3. Rebuild application
mvn clean compile package

# 4. Check if port 8080 is free
netstat -an | findstr :8080
```

## Debug Steps

1. **Enable detailed logging** - Already added to UserDAO.java
2. **Check browser network tab** - Look for 500 errors
3. **Verify database tables exist** - Use MySQL Workbench or command line
4. **Test with simple data** - Try registering with basic info
5. **Check servlet mapping** - Ensure `/register` maps correctly

## Error Messages & Solutions

| Error | Solution |
|-------|----------|
| "Registration failed. Please try again." | Database connection issue |
| "Email already registered" | Use different email or check existing users |
| "Passwords do not match" | Ensure both password fields match |
| "All fields are required" | Fill all form fields |
| 500 Internal Server Error | Check server logs for stack trace |
| 404 Not Found | Verify servlet mapping in web.xml |

## Contact Points
- Database: `tourism_booking` on localhost:3306
- Application: http://localhost:8080/tourism/register
- Admin panel: http://localhost:8080/tourism/admin/login
