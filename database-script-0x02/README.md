# Database Seeding - ALX Airbnb

## Overview
This directory contains SQL scripts to populate the ALX Airbnb database with realistic sample data.

## Files
- `seed.sql` - Sample data insertion script

## Sample Data Overview

### Users (8 records)
- **Guests**: 4 users who book properties
- **Hosts**: 3 users who list properties
- **Admins**: 1 administrative user
- All passwords are hashed using bcrypt

### Properties (6 records)
- Various property types: apartments, villas, cabins, lofts
- Different locations across major US cities
- Price range: $120 - $300 per night
- Realistic descriptions and amenities

### Bookings (6 records)
- Mix of booking statuses: confirmed, pending, canceled
- Realistic date ranges and pricing
- Proper relationships between users and properties

### Payments (4 records)
- Only for confirmed bookings
- Various payment methods: credit_card, paypal, stripe
- Amounts match booking totals

### Reviews (5 records)
- Ratings from 1-5 stars
- Realistic review comments
- Only for completed stays

### Messages (6 records)
- Communication between guests and hosts
- Realistic conversation scenarios
- Inquiry and thank you messages

## Data Characteristics

### Realistic Scenarios
- Guests booking multiple properties
- Hosts with multiple listings
- Cancelled bookings (no payments)
- Follow-up messages and reviews

### Data Integrity
- All foreign keys properly linked
- No orphaned records
- Consistent timestamps
- Valid constraint compliance

## Usage
```sql
-- Execute the seeding script
mysql -u username -p alx_airbnb < seed.sql
```

## Verification
The script includes a verification query at the end to show record counts for each table.

## Notes
- UUIDs are manually assigned for consistency
- Dates are set in future for active booking scenarios
- All email addresses are fictional
- Phone numbers follow standard format but are fictional