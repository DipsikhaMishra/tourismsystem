-- Complete Database Rebuild - Fix All Foreign Key Issues
-- This script will completely rebuild the database with correct structure

USE tourism_booking;

-- Step 1: Disable foreign key checks
SET FOREIGN_KEY_CHECKS = 0;

-- Step 2: Drop all tables in any order
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS packages;
DROP TABLE IF EXISTS admin;

-- Step 3: Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Step 4: Create tables in correct order (parent tables first)

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role ENUM('USER', 'ADMIN') DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tour packages table
CREATE TABLE packages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    location VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    duration INT NOT NULL,
    description TEXT,
    image_url VARCHAR(500),
    package_type VARCHAR(50) DEFAULT 'STANDARD',
    max_capacity INT DEFAULT 50,
    available_slots INT DEFAULT 50,
    start_date DATE,
    end_date DATE,
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Admin table
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    last_login TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Bookings table (child table with foreign keys)
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    package_id INT NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    travel_date DATE NOT NULL,
    number_of_people INT DEFAULT 1,
    total_amount DECIMAL(10, 2) NOT NULL,
    status ENUM('PENDING', 'CONFIRMED', 'CANCELLED', 'COMPLETED') DEFAULT 'PENDING',
    payment_status ENUM('PENDING', 'PAID', 'REFUNDED') DEFAULT 'PENDING',
    payment_method VARCHAR(50),
    special_requests TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (package_id) REFERENCES packages(id) ON DELETE CASCADE
);

-- Step 5: Insert sample data

-- Insert admin user (password: admin123)
INSERT INTO admin (username, password, email, full_name) VALUES 
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMye.IjZjcOPcpmAjeyzzn4fvzb2S2kHO/i', 'admin@tourism.com', 'System Administrator');

-- Insert sample users (password: user123)
INSERT INTO users (name, email, password, phone, role) VALUES
('John Doe', 'john@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9876543210', 'USER'),
('Jane Smith', 'jane@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9876543211', 'USER');

-- Insert sample packages
INSERT INTO packages (title, location, price, duration, description, image_url, package_type, max_capacity, available_slots, start_date, end_date) VALUES
('Golden Triangle Tour', 'Delhi-Agra-Jaipur', 15000.00, 5, 'Explore the magnificent Golden Triangle covering Delhi, Agra, and Jaipur with historical monuments and cultural experiences.', 'images/golden-triangle.jpg', 'CULTURAL', 20, 20, '2024-01-15', '2024-12-31'),
('Kerala Backwaters', 'Kerala', 25000.00, 7, 'Experience the serene backwaters of Kerala with houseboat stays and traditional cuisine.', 'images/kerala-backwaters.jpg', 'NATURE', 15, 15, '2024-01-01', '2024-12-31'),
('Goa Beach Paradise', 'Goa', 12000.00, 4, 'Relax on the beautiful beaches of Goa with water sports and nightlife.', 'images/goa-beach.jpg', 'BEACH', 25, 25, '2024-01-01', '2024-12-31'),
('Himalayan Adventure', 'Himachal Pradesh', 30000.00, 10, 'Trek through the majestic Himalayas with camping and adventure activities.', 'images/himalayan-trek.jpg', 'ADVENTURE', 12, 12, '2024-03-01', '2024-10-31'),
('Rajasthan Royal Tour', 'Rajasthan', 20000.00, 8, 'Discover the royal heritage of Rajasthan with palace visits and cultural shows.', 'images/rajasthan-royal.jpg', 'CULTURAL', 18, 18, '2024-01-01', '2024-12-31');

-- Step 6: Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_packages_location ON packages(location);
CREATE INDEX idx_packages_price ON packages(price);
CREATE INDEX idx_bookings_user_id ON bookings(user_id);
CREATE INDEX idx_bookings_package_id ON bookings(package_id);
CREATE INDEX idx_bookings_status ON bookings(status);

-- Step 7: Verify all tables
SHOW TABLES;
DESCRIBE users;
DESCRIBE bookings;
SELECT COUNT(*) as user_count FROM users;
SELECT COUNT(*) as package_count FROM packages;
SELECT COUNT(*) as admin_count FROM admin;
