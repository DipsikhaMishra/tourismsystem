-- Fix Admin Password Issue
-- This script will update the admin password to a working BCrypt hash

USE tourism_booking;

-- Delete existing admin record (if any)
DELETE FROM admin WHERE username = 'admin';

-- Insert new admin with correct BCrypt hash for password "admin123"
-- Hash generated with BCrypt.hashpw("admin123", BCrypt.gensalt())
INSERT INTO admin (username, password, email, full_name) VALUES 
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMye.IjZjcOPcpmAjeyzzn4fvzb2S2kHO/i', 'admin@tourism.com', 'System Administrator');

-- Alternative: Insert with plain text password for testing (less secure)
-- INSERT INTO admin (username, password, email, full_name) VALUES 
-- ('admin', 'admin123', 'admin@tourism.com', 'System Administrator');

-- Verify the admin record
SELECT id, username, email, full_name, LEFT(password, 20) as password_hash FROM admin WHERE username = 'admin';
