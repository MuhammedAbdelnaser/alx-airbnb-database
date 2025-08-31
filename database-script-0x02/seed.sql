-- ALX Airbnb Sample Data
-- This script populates the database with realistic sample data

USE alx_airbnb;

-- Insert sample users
INSERT INTO User (user_id, first_name, last_name, email, password_hash, phone_number, role) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'John', 'Doe', 'john.doe@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567890', 'guest'),
('550e8400-e29b-41d4-a716-446655440002', 'Jane', 'Smith', 'jane.smith@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567891', 'host'),
('550e8400-e29b-41d4-a716-446655440003', 'Alice', 'Johnson', 'alice.johnson@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567892', 'host'),
('550e8400-e29b-41d4-a716-446655440004', 'Bob', 'Wilson', 'bob.wilson@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567893', 'guest'),
('550e8400-e29b-41d4-a716-446655440005', 'Carol', 'Brown', 'carol.brown@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567894', 'admin'),
('550e8400-e29b-41d4-a716-446655440006', 'David', 'Miller', 'david.miller@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567895', 'host'),
('550e8400-e29b-41d4-a716-446655440007', 'Emma', 'Davis', 'emma.davis@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567896', 'guest'),
('550e8400-e29b-41d4-a716-446655440008', 'Frank', 'Garcia', 'frank.garcia@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewfCAYtIhHqLGNm6', '+1234567897', 'guest');

-- Insert sample properties
INSERT INTO Property (property_id, host_id, name, description, location, price_per_night) VALUES
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440002', 'Cozy Downtown Apartment', 'A beautiful 2-bedroom apartment in the heart of the city with modern amenities and great views.', 'New York, NY', 150.00),
('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440003', 'Beachfront Villa', 'Luxurious beachfront villa with private pool and stunning ocean views. Perfect for vacation.', 'Miami, FL', 300.00),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440002', 'Mountain Cabin Retreat', 'Rustic cabin in the mountains with fireplace and hiking trails nearby. Great for nature lovers.', 'Denver, CO', 120.00),
('660e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440006', 'Modern Loft in Arts District', 'Contemporary loft space with exposed brick and modern fixtures in trendy arts district.', 'Los Angeles, CA', 200.00),
('660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440003', 'Historic Brownstone', 'Charming historic brownstone with original hardwood floors and vintage details.', 'Boston, MA', 180.00),
('660e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440006', 'Lake House Getaway', 'Peaceful lake house with dock access and beautiful sunset views. Perfect for relaxation.', 'Austin, TX', 175.00);

-- Insert sample bookings
INSERT INTO Booking (booking_id, property_id, user_id, start_date, end_date, total_price, status) VALUES
('770e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', '2024-09-15', '2024-09-18', 450.00, 'confirmed'),
('770e8400-e29b-41d4-a716-446655440002', '660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440004', '2024-10-01', '2024-10-05', 1200.00, 'confirmed'),
('770e8400-e29b-41d4-a716-446655440003', '660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440007', '2024-09-20', '2024-09-22', 240.00, 'pending'),
('770e8400-e29b-41d4-a716-446655440004', '660e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', '2024-11-10', '2024-11-13', 600.00, 'confirmed'),
('770e8400-e29b-41d4-a716-446655440005', '660e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440008', '2024-12-01', '2024-12-03', 360.00, 'canceled'),
('770e8400-e29b-41d4-a716-446655440006', '660e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440004', '2024-09-25', '2024-09-28', 525.00, 'confirmed');

-- Insert sample payments
INSERT INTO Payment (payment_id, booking_id, amount, payment_method) VALUES
('880e8400-e29b-41d4-a716-446655440001', '770e8400-e29b-41d4-a716-446655440001', 450.00, 'credit_card'),
('880e8400-e29b-41d4-a716-446655440002', '770e8400-e29b-41d4-a716-446655440002', 1200.00, 'stripe'),
('880e8400-e29b-41d4-a716-446655440003', '770e8400-e29b-41d4-a716-446655440004', 600.00, 'paypal'),
('880e8400-e29b-41d4-a716-446655440004', '770e8400-e29b-41d4-a716-446655440006', 525.00, 'credit_card');

-- Insert sample reviews
INSERT INTO Review (review_id, property_id, user_id, rating, comment) VALUES
('990e8400-e29b-41d4-a716-446655440001', '660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 5, 'Amazing apartment! Perfect location and very clean. Host was very responsive and helpful.'),
('990e8400-e29b-41d4-a716-446655440002', '660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440004', 4, 'Beautiful beachfront property with stunning views. The pool was a nice touch. Minor issues with wifi.'),
('990e8400-e29b-41d4-a716-446655440003', '660e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440001', 5, 'Incredible loft in great neighborhood. Modern amenities and excellent location for exploring the city.'),
('990e8400-e29b-41d4-a716-446655440004', '660e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440004', 4, 'Peaceful lake house with beautiful views. Perfect for a relaxing getaway. Would definitely return.'),
('990e8400-e29b-41d4-a716-446655440005', '660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440008', 3, 'Good location but the apartment was smaller than expected. Clean and functional but not exceptional.');

-- Insert sample messages
INSERT INTO Message (message_id, sender_id, recipient_id, message_body) VALUES
('aa0e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440002', 'Hi! I am interested in booking your downtown apartment for next month. Is it available?'),
('aa0e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'Hello! Yes, the apartment is available. Let me know your specific dates and I can check availability.'),
('aa0e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440003', 'Thank you for the wonderful stay at your beachfront villa! We had an amazing time.'),
('aa0e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440004', 'So glad you enjoyed your stay! You are welcome back anytime. Thanks for being great guests.'),
('aa0e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440002', 'Hi, I have a question about the mountain cabin. Are pets allowed?'),
('aa0e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440007', 'Unfortunately, pets are not allowed in the mountain cabin. Let me know if you have other questions!');

-- Verify data insertion
SELECT 'Users' as table_name, COUNT(*) as record_count FROM User
UNION ALL
SELECT 'Properties', COUNT(*) FROM Property
UNION ALL
SELECT 'Bookings', COUNT(*) FROM Booking
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payment
UNION ALL
SELECT 'Reviews', COUNT(*) FROM Review
UNION ALL
SELECT 'Messages', COUNT(*) FROM Message;