# Database Schema - ALX Airbnb

## Overview
This directory contains the SQL Data Definition Language (DDL) scripts for creating the ALX Airbnb database schema.

## Files
- `schema.sql` - Complete database schema creation script

## Database Structure

### Tables Created
1. **User** - Stores user information (guests, hosts, admins)
2. **Property** - Stores property listings
3. **Booking** - Stores booking information
4. **Payment** - Stores payment records
5. **Review** - Stores property reviews
6. **Message** - Stores messages between users

### Key Features
- **UUID Primary Keys**: All tables use UUID for primary keys for better scalability
- **Foreign Key Constraints**: Proper referential integrity with CASCADE deletes
- **Data Validation**: Check constraints for ratings, dates, and other business rules
- **Indexes**: Strategic indexing for optimal query performance
- **ENUM Types**: Used for status fields and categorical data

### Performance Optimizations
- Indexes on frequently queried columns (email, location, dates)
- Composite indexes for multi-column queries
- Proper data types for efficient storage

## Usage
```sql
-- Execute the schema creation
mysql -u username -p < schema.sql
```

## Dependencies
- MySQL 8.0+ (for UUID() function support)
- Proper database permissions for table creation

## Notes
- The schema follows 3NF normalization principles
- All timestamp fields use UTC
- Soft deletes can be implemented by adding `deleted_at` columns if needed