-- Fix existing packages by adding missing max_capacity and available_slots values

USE tourism_booking;

-- Update existing packages to add max_capacity and available_slots
UPDATE packages SET 
    max_capacity = CASE 
        WHEN title LIKE '%Golden Triangle%' THEN 20
        WHEN title LIKE '%Kerala%' THEN 15
        WHEN title LIKE '%Goa%' THEN 25
        WHEN title LIKE '%Himalayan%' THEN 12
        WHEN title LIKE '%Rajasthan%' THEN 18
        ELSE 20
    END,
    available_slots = CASE 
        WHEN title LIKE '%Golden Triangle%' THEN 20
        WHEN title LIKE '%Kerala%' THEN 15
        WHEN title LIKE '%Goa%' THEN 25
        WHEN title LIKE '%Himalayan%' THEN 12
        WHEN title LIKE '%Rajasthan%' THEN 18
        ELSE 20
    END
WHERE max_capacity IS NULL OR available_slots IS NULL;

-- Verify the packages
SELECT id, title, location, price, max_capacity, available_slots, status FROM packages;
