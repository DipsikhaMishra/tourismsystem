-- Update existing packages with high-quality images
-- Run this if you already have packages in your database and want to update their images

USE tourism_booking;

-- Update images for existing packages based on title matching
UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1564507592333-c60657eea523?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Golden Triangle%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1477587458883-47145ed94245?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Rajasthan%' OR title LIKE '%Royal Heritage%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1582510003544-4d00b7f74220?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Temple%' OR title LIKE '%South India%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Kerala%' OR title LIKE '%Backwater%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Kashmir%' OR title LIKE '%Valley%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Himalayan%' OR title LIKE '%Trek%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1571115764595-644a1f56a55c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Ladakh%' OR title LIKE '%Bike%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Goa%' OR title LIKE '%Beach Festival%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Andaman%' OR title LIKE '%Tropical%';

UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE title LIKE '%Lakshadweep%' OR title LIKE '%Coral%';

-- Update any remaining placeholder images
UPDATE packages SET image_url = 'https://images.unsplash.com/photo-1488646953014-85cb44e25828?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80' 
WHERE image_url LIKE '%placeholder%' OR image_url LIKE '%via.placeholder%';

-- Verify the updates
SELECT id, title, image_url FROM packages ORDER BY package_type, title;

-- Show summary
SELECT 'Package images updated successfully!' as message;
SELECT COUNT(*) as total_packages, 
       COUNT(CASE WHEN image_url NOT LIKE '%placeholder%' THEN 1 END) as packages_with_real_images
FROM packages;
