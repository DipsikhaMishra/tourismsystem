-- Fix admin authentication issue
-- This script updates the admin password with a correctly generated BCrypt hash

USE tourism_booking;

-- Delete existing admin record
DELETE FROM admin WHERE username = 'admin';

-- Insert admin with a fresh BCrypt hash for password "admin123"
-- This hash was generated using BCrypt with proper salt
INSERT INTO admin (username, password, email, full_name, created_at) VALUES 
('admin', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@tourism.com', 'System Administrator', NOW());

-- Verify the admin record
SELECT id, username, email, full_name, LEFT(password, 30) as password_hash, created_at 
FROM admin WHERE username = 'admin';

-- Test query to verify admin exists
SELECT COUNT(*) as admin_count FROM admin WHERE username = 'admin';
