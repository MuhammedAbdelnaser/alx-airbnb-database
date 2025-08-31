# Entity-Relationship Diagram Requirements

## Project Overview
This document outlines the entities, attributes, and relationships for the ALX Airbnb database design.

## Core Entities

### 1. User
- **Primary Key**: user_id (UUID)
- **Attributes**:
  - first_name (VARCHAR)
  - last_name (VARCHAR)
  - email (VARCHAR, UNIQUE)
  - password_hash (VARCHAR)
  - phone_number (VARCHAR)
  - role (ENUM: guest, host, admin)
  - created_at (TIMESTAMP)
  - updated_at (TIMESTAMP)

### 2. Property
- **Primary Key**: property_id (UUID)
- **Attributes**:
  - host_id (UUID, Foreign Key → User.user_id)
  - name (VARCHAR)
  - description (TEXT)
  - location (VARCHAR)
  - price_per_night (DECIMAL)
  - created_at (TIMESTAMP)
  - updated_at (TIMESTAMP)

### 3. Booking
- **Primary Key**: booking_id (UUID)
- **Attributes**:
  - property_id (UUID, Foreign Key → Property.property_id)
  - user_id (UUID, Foreign Key → User.user_id)
  - start_date (DATE)
  - end_date (DATE)
  - total_price (DECIMAL)
  - status (ENUM: pending, confirmed, canceled)
  - created_at (TIMESTAMP)

### 4. Payment
- **Primary Key**: payment_id (UUID)
- **Attributes**:
  - booking_id (UUID, Foreign Key → Booking.booking_id)
  - amount (DECIMAL)
  - payment_date (TIMESTAMP)
  - payment_method (ENUM: credit_card, paypal, stripe)

### 5. Review
- **Primary Key**: review_id (UUID)
- **Attributes**:
  - property_id (UUID, Foreign Key → Property.property_id)
  - user_id (UUID, Foreign Key → User.user_id)
  - rating (INTEGER, 1-5)
  - comment (TEXT)
  - created_at (TIMESTAMP)

### 6. Message
- **Primary Key**: message_id (UUID)
- **Attributes**:
  - sender_id (UUID, Foreign Key → User.user_id)
  - recipient_id (UUID, Foreign Key → User.user_id)
  - message_body (TEXT)
  - sent_at (TIMESTAMP)

## Relationships

1. **User ↔ Property** (One-to-Many)
   - One user (host) can have multiple properties
   - Each property belongs to one host

2. **User ↔ Booking** (One-to-Many)
   - One user can make multiple bookings
   - Each booking belongs to one user

3. **Property ↔ Booking** (One-to-Many)
   - One property can have multiple bookings
   - Each booking is for one property

4. **Booking ↔ Payment** (One-to-One)
   - Each booking has one payment
   - Each payment belongs to one booking

5. **User ↔ Review** (One-to-Many)
   - One user can write multiple reviews
   - Each review is written by one user

6. **Property ↔ Review** (One-to-Many)
   - One property can have multiple reviews
   - Each review is for one property

7. **User ↔ Message** (Many-to-Many)
   - Users can send messages to multiple users
   - Users can receive messages from multiple users

## ER Diagram Instructions

Create a visual representation using Draw.io that includes:
- All entities with their attributes
- Primary keys (marked with key symbol)
- Foreign keys (marked with FK)
- Relationship lines with cardinality notation
- Entity boxes with clear attribute listings
