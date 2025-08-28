-- Complete Users Table Fix - Check and Recreate Properly
-- This script will check the current structure and fix it completely

USE tourism_booking;

-- First, let's see what columns actually exist
DESCRIBE users;

-- Check what's in the users table
SELECT * FROM users LIMIT 5;

-- Since the table structure is completely wrong, we need to recreate it properly
-- Step 1: Disable foreign key checks
SET FOREIGN_KEY_CHECKS = 0;

-- Step 2: Drop the malformed users table
DROP TABLE IF EXISTS users;

-- Step 3: Create users table with correct structure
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

-- Step 4: Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Step 5: Insert sample users for testing
INSERT INTO users (name, email, password, phone, role) VALUES
('John Doe', 'john@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9876543210', 'USER'),
('Jane Smith', 'jane@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9876543211', 'USER');

-- Step 6: Verify the table structure is correct
DESCRIBE users;
SELECT id, name, email, role FROM users;
