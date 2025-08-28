# 🚀 Quick Setup Guide - Tourism Booking System

## ✅ Current Status
- ✅ Java 24 detected and working
- ✅ All code fixes applied
- ✅ Database rebuild script ready
- ✅ Test page created
- ⚠️ Maven not installed (will use IDE instead)

## 📋 Next Steps (5 minutes to complete)

### 1. Setup Database (2 minutes)
**Option A - MySQL Workbench:**
```
1. Open MySQL Workbench
2. Connect to your MySQL server
3. File → Open SQL Script → Select: rebuild-database.sql
4. Click Execute (⚡) button
5. Verify tables created: users, admin, packages, bookings
```

**Option B - phpMyAdmin:**
```
1. Open phpMyAdmin in browser
2. Create database: tourism_booking
3. Import → Choose file: rebuild-database.sql
4. Click Go
```

### 2. Deploy to Server (2 minutes)
**Using Eclipse/IntelliJ:**
```
1. Right-click project → Run As → Run on Server
2. Select Apache Tomcat
3. Add project to server
4. Start server
```

**Manual Deployment:**
```
1. Build project in IDE
2. Copy WAR file to Tomcat webapps/
3. Start Tomcat
```

### 3. Test Everything (1 minute)
```
1. Open: http://localhost:8080/tourism-booking-system/test-complete.jsp
2. Verify all tests show ✅ green checkmarks
3. Test login with default credentials
```

## 🔑 Default Login Credentials

| Role  | Username/Email      | Password  |
|-------|-------------------|-----------|
| Admin | admin             | admin123  |
| User  | john@example.com  | user123   |

## 🎯 Success Checklist

- [ ] Database created with sample data
- [ ] Application deployed to Tomcat
- [ ] Test page shows all green ✅
- [ ] Can login as admin
- [ ] Can login as user
- [ ] Can browse packages
- [ ] Can create bookings

## 🔧 If Something Goes Wrong

**Database Issues:**
- Check MySQL is running
- Verify database name: `tourism_booking`
- Check credentials in web.xml

**Server Issues:**
- Check Tomcat is running on port 8080
- Verify context path: `/tourism-booking-system`
- Check server logs for errors

**Authentication Issues:**
- Verify sample data was inserted
- Check server logs for BCrypt errors

---

## 🎉 You're Ready!

Once all checkboxes above are ✅, your tourism booking system is fully functional with:
- User registration & authentication
- Admin panel & management
- Package browsing & search
- Booking system
- Complete error handling

**Main URL:** `http://localhost:8080/tourism-booking-system/`
