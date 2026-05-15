# Tourism Booking System

A full-stack web-based tourism booking system built with Java Servlets, JSP, JDBC, and MySQL.

CONTRIBUTORS-
1.Arnab Mal
2.Ashutosh Kumar Pathak
3.Asmi Rathore Singh
4.Dipshikha Mishra
5.Ayushi Kumari Shaw

## Features

### User Module
- User registration and login with session management
- Browse available tour packages with search and filtering
- Book packages with payment method selection
- View booking history and cancel bookings
- Profile management with password change

### Admin Module
- Secure admin login
- Dashboard with system statistics
- Manage tour packages (add, edit, delete)
- Manage bookings (approve, cancel, complete)
- View reports and analytics

## Technology Stack

- **Backend**: Java Servlets, JSP, JDBC
- **Frontend**: HTML5, CSS3, JavaScript, Bootstrap 5
- **Database**: MySQL
- **Server**: Apache Tomcat
- **Build Tool**: Maven

## Prerequisites

1. **Java Development Kit (JDK) 11 or higher**
2. **Apache Maven 3.6+**
3. **MySQL 8.0+**
4. **Apache Tomcat 9.0+**
5. **IDE** (Eclipse, IntelliJ IDEA, or VS Code)

## Setup Instructions

### 1. Database Setup

1. Install MySQL and start the MySQL service
2. Create the database and tables:
   ```sql
   mysql -u root -p < database/schema.sql
   ```
   Or manually execute the SQL commands in `database/schema.sql`

3. Update database credentials in `web.xml`:
   ```xml
   <context-param>
       <param-name>db.username</param-name>
       <param-value>your_username</param-value>
   </context-param>
   <context-param>
       <param-name>db.password</param-name>
       <param-value>your_password</param-value>
   </context-param>
   ```

### 2. Project Setup

1. Clone or download the project
2. Open terminal/command prompt in the project directory
3. Build the project:
   ```bash
   mvn clean compile
   ```

### 3. Deploy to Tomcat

#### Option A: Using Maven Tomcat Plugin
```bash
mvn tomcat7:run
```
Access the application at: `http://localhost:8080/tourism`

#### Option B: Manual Deployment
1. Build the WAR file:
   ```bash
   mvn clean package
   ```
2. Copy `target/tourism-booking-system.war` to Tomcat's `webapps` directory
3. Start Tomcat server
4. Access at: `http://localhost:8080/tourism-booking-system`

#### Option C: IDE Deployment
1. Import project into your IDE
2. Configure Tomcat server in IDE
3. Deploy and run the project

## Default Credentials

### Admin Login
- **Username**: `admin`
- **Password**: `admin123`
- **URL**: `http://localhost:8080/tourism/admin/login`

### Sample User Login
- **Email**: `john@example.com`
- **Password**: `user123`

## Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── com/tourism/
│   │       ├── dao/           # Data Access Objects
│   │       ├── filter/        # Authentication filters
│   │       ├── model/         # Entity classes
│   │       ├── servlet/       # Servlet controllers
│   │       │   ├── admin/     # Admin servlets
│   │       │   └── user/      # User servlets
│   │       └── util/          # Utility classes
│   └── webapp/
│       ├── admin/             # Admin JSP pages
│       ├── error/             # Error pages
│       ├── WEB-INF/
│       └── *.jsp              # Main JSP pages
├── database/
│   └── schema.sql             # Database schema
├── pom.xml                    # Maven configuration
└── web.xml                    # Web application configuration
```

## Usage Guide

### For Users
1. Register a new account or login with existing credentials
2. Browse available tour packages
3. Use search and filters to find desired packages
4. View package details and book tours
5. Manage bookings and profile from user dashboard

### For Administrators
1. Login with admin credentials
2. View dashboard statistics
3. Manage tour packages (add/edit/delete)
4. Manage user bookings (approve/cancel)
5. Monitor system activity

## Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Verify MySQL is running
   - Check database credentials in `web.xml`
   - Ensure database and tables exist

2. **Port Already in Use**
   - Change port in `pom.xml` (tomcat7-maven-plugin configuration)
   - Or stop the service using the port

3. **Build Errors**
   - Ensure JDK 11+ is installed
   - Run `mvn clean install` to download dependencies

4. **404 Error**
   - Check if Tomcat is running
   - Verify the correct URL path
   - Ensure WAR file is deployed properly

## API Endpoints

### User Endpoints
- `GET /` - Home page
- `GET /packages` - List packages
- `GET/POST /login` - User login
- `GET/POST /register` - User registration
- `GET/POST /user/booking` - Booking management
- `GET/POST /user/profile` - Profile management

### Admin Endpoints
- `GET/POST /admin/login` - Admin login
- `GET /admin/dashboard` - Admin dashboard
- `GET/POST /admin/packages` - Package management
- `GET/POST /admin/bookings` - Booking management

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is for educational purposes.
