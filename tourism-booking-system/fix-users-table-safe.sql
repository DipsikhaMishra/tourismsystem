-- Safe Users Table Fix - Handle Foreign Key Constraints
-- This script will safely add the missing 'name' column without dropping tables

USE tourism_booking;

-- Check current table structure
DESCRIBE users;

-- Option 1: Add missing name column (if it doesn't exist)
-- This is the safest approach if you have existing data
ALTER TABLE users ADD COLUMN name VARCHAR(100) NOT NULL DEFAULT 'User' AFTER id;

-- Update existing records to have proper names (optional)
UPDATE users SET name = CONCAT('User ', id) WHERE name = 'User';

-- Verify the fix
DESCRIBE users;
SELECT id, name, email FROM users LIMIT 5;

-- Alternative Option 2: If you need to recreate tables completely
-- Uncomment the following lines only if you want to start fresh:

/*
-- Disable foreign key checks temporarily
SET FOREIGN_KEY_CHECKS = 0;

-- Drop tables in correct order (child tables first)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS packages;
DROP TABLE IF EXISTS admin;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Recreate all tables (run the full schema.sql after this)
-- Then run: SOURCE C:/Users/91790/Desktop/tourism-booking-system/database/schema.sql
*/
