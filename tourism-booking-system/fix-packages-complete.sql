-- Complete fix for packages table - insert sample data if missing or fix existing data

USE tourism_booking;

-- First, check what we have
SELECT 'Current packages:' as info;
SELECT id, title, status, max_capacity, available_slots FROM packages;

-- Delete any existing packages to start fresh
DELETE FROM packages;

-- Insert sample packages with all required fields
INSERT INTO packages (title, location, price, duration, description, image_url, package_type, max_capacity, available_slots, start_date, end_date, status) VALUES
('Golden Triangle Tour', 'Delhi-Agra-Jaipur', 15000.00, 5, 'Explore the magnificent Golden Triangle covering Delhi, Agra, and Jaipur with historical monuments and cultural experiences.', 'https://via.placeholder.com/400x200?text=Golden+Triangle', 'CULTURAL', 20, 20, '2024-01-15', '2024-12-31', 'ACTIVE'),
('Kerala Backwaters', 'Kerala', 25000.00, 7, 'Experience the serene backwaters of Kerala with houseboat stays and traditional cuisine.', 'https://via.placeholder.com/400x200?text=Kerala+Backwaters', 'NATURE', 15, 15, '2024-01-01', '2024-12-31', 'ACTIVE'),
('Goa Beach Paradise', 'Goa', 12000.00, 4, 'Relax on the beautiful beaches of Goa with water sports and nightlife.', 'https://via.placeholder.com/400x200?text=Goa+Beach', 'BEACH', 25, 25, '2024-01-01', '2024-12-31', 'ACTIVE'),
('Himalayan Adventure', 'Himachal Pradesh', 30000.00, 10, 'Trek through the majestic Himalayas with camping and adventure activities.', 'https://via.placeholder.com/400x200?text=Himalayan+Trek', 'ADVENTURE', 12, 12, '2024-03-01', '2024-10-31', 'ACTIVE'),
('Rajasthan Royal Tour', 'Rajasthan', 20000.00, 8, 'Discover the royal heritage of Rajasthan with palace visits and cultural shows.', 'https://via.placeholder.com/400x200?text=Rajasthan+Royal', 'CULTURAL', 18, 18, '2024-01-01', '2024-12-31', 'ACTIVE'),
('Mumbai City Explorer', 'Mumbai', 8000.00, 3, 'Explore the bustling city of Mumbai with its iconic landmarks and street food.', 'https://via.placeholder.com/400x200?text=Mumbai+City', 'CULTURAL', 30, 30, '2024-01-01', '2024-12-31', 'ACTIVE'),
('Andaman Island Getaway', 'Andaman', 35000.00, 6, 'Pristine beaches and crystal clear waters of the Andaman Islands.', 'https://via.placeholder.com/400x200?text=Andaman+Islands', 'BEACH', 16, 16, '2024-01-01', '2024-12-31', 'ACTIVE');

-- Verify the packages were inserted correctly
SELECT 'After insertion:' as info;
SELECT id, title, location, price, status, max_capacity, available_slots FROM packages ORDER BY id;

-- Count verification
SELECT 
    COUNT(*) as total_packages,
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) as active_packages
FROM packages;
