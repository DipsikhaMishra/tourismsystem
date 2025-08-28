-- Insert 10 different tour packages with complete details

USE tourism_booking;

-- Clear existing packages first
DELETE FROM packages;

-- Insert 10 diverse tour packages
INSERT INTO packages (title, location, price, duration, description, image_url, package_type, max_capacity, available_slots, start_date, end_date, status) VALUES

-- Cultural Packages
('Golden Triangle Tour', 'Delhi-Agra-Jaipur', 15000.00, 5, 'Explore the magnificent Golden Triangle covering Delhi, Agra, and Jaipur with historical monuments and cultural experiences including Taj Mahal, Red Fort, and Hawa Mahal.', 'https://images.unsplash.com/photo-1564507592333-c60657eea523?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'CULTURAL', 20, 20, '2024-01-15', '2024-12-31', 'ACTIVE'),

('Rajasthan Royal Heritage', 'Rajasthan', 22000.00, 8, 'Discover the royal heritage of Rajasthan with visits to magnificent palaces, forts, and experience traditional Rajasthani culture with folk dances and royal cuisine.', 'https://images.unsplash.com/photo-1477587458883-47145ed94245?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'CULTURAL', 18, 18, '2024-01-01', '2024-12-31', 'ACTIVE'),

('South India Temple Trail', 'Tamil Nadu-Karnataka', 18000.00, 7, 'Journey through ancient temples of South India including Meenakshi Temple, Brihadeeswarar Temple, and Hampi ruins with spiritual experiences and classical music.', 'https://images.unsplash.com/photo-1582510003544-4d00b7f74220?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'CULTURAL', 16, 16, '2024-01-01', '2024-12-31', 'ACTIVE'),

-- Nature Packages
('Kerala Backwaters Cruise', 'Kerala', 25000.00, 6, 'Experience the serene backwaters of Kerala with traditional houseboat stays, Ayurvedic treatments, spice plantation visits, and authentic Kerala cuisine.', 'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'NATURE', 15, 15, '2024-01-01', '2024-12-31', 'ACTIVE'),

('Kashmir Valley Paradise', 'Jammu & Kashmir', 28000.00, 7, 'Explore the breathtaking beauty of Kashmir with Dal Lake shikara rides, Mughal gardens, snow-capped mountains, and traditional Kashmiri hospitality.', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'NATURE', 14, 14, '2024-04-01', '2024-10-31', 'ACTIVE'),

-- Adventure Packages
('Himalayan Trekking Expedition', 'Himachal Pradesh', 32000.00, 10, 'Challenge yourself with high-altitude trekking in the Himalayas, camping under stars, river crossing, and experiencing mountain village life.', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'ADVENTURE', 12, 12, '2024-03-01', '2024-10-31', 'ACTIVE'),

('Ladakh Bike Adventure', 'Ladakh', 35000.00, 9, 'Epic motorcycle journey through the worlds highest motorable passes, Buddhist monasteries, and stunning landscapes of the cold desert.', 'https://images.unsplash.com/photo-1571115764595-644a1f56a55c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'ADVENTURE', 10, 10, '2024-05-01', '2024-09-30', 'ACTIVE'),

-- Beach Packages
('Goa Beach Festival', 'Goa', 14000.00, 5, 'Relax on pristine beaches of Goa with water sports, beach parties, Portuguese heritage tours, and vibrant nightlife experiences.', 'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'BEACH', 25, 25, '2024-01-01', '2024-12-31', 'ACTIVE'),

('Andaman Tropical Paradise', 'Andaman & Nicobar', 38000.00, 8, 'Discover pristine beaches, coral reefs, scuba diving, snorkeling, and the untouched beauty of tropical islands with crystal clear waters.', 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'BEACH', 16, 16, '2024-01-01', '2024-12-31', 'ACTIVE'),

('Lakshadweep Coral Islands', 'Lakshadweep', 45000.00, 6, 'Exclusive island hopping experience in Lakshadweep with pristine coral beaches, lagoons, water sports, and marine life exploration.', 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', 'BEACH', 8, 8, '2024-01-01', '2024-12-31', 'ACTIVE');

-- Verify the insertion
SELECT 'Package insertion completed!' as message;
SELECT id, title, location, price, duration, package_type, max_capacity, available_slots, status FROM packages ORDER BY package_type, price;

-- Summary statistics
SELECT 
    package_type,
    COUNT(*) as package_count,
    AVG(price) as avg_price,
    SUM(available_slots) as total_slots
FROM packages 
GROUP BY package_type
ORDER BY package_type;
