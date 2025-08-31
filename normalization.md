# Database Normalization Analysis

## Overview
This document explains the normalization process applied to the ALX Airbnb database design to achieve Third Normal Form (3NF).

## Initial Analysis

### First Normal Form (1NF)
**Requirement**: Each table cell contains atomic values, and each record is unique.

**Status**: ✅ Achieved
- All attributes contain atomic values
- No repeating groups or arrays
- Each table has a primary key (UUID)

### Second Normal Form (2NF)
**Requirement**: Must be in 1NF and all non-key attributes must be fully functionally dependent on the primary key.

**Status**: ✅ Achieved
- All tables have single-column primary keys (UUID)
- No partial dependencies exist
- All non-key attributes depend on the entire primary key

### Third Normal Form (3NF)
**Requirement**: Must be in 2NF and no transitive dependencies exist.

**Analysis and Adjustments**:

#### User Table
- **Original**: All attributes directly depend on user_id
- **Status**: ✅ Already in 3NF
- No transitive dependencies identified

#### Property Table
- **Original**: All attributes directly depend on property_id
- **Potential Issue**: Location could be normalized further
- **Decision**: Keep location as VARCHAR for simplicity (could be normalized to separate Location table in future)
- **Status**: ✅ Acceptable for current requirements

#### Booking Table
- **Original**: All attributes directly depend on booking_id
- **Analysis**: total_price could be calculated from property price and dates
- **Decision**: Keep total_price for performance (calculated field, stored for efficiency)
- **Status**: ✅ Acceptable trade-off

#### Payment Table
- **Original**: All attributes directly depend on payment_id
- **Status**: ✅ Already in 3NF

#### Review Table
- **Original**: All attributes directly depend on review_id
- **Status**: ✅ Already in 3NF

#### Message Table
- **Original**: All attributes directly depend on message_id
- **Status**: ✅ Already in 3NF

## Normalization Steps Taken

### Step 1: Eliminate Repeating Groups (1NF)
- Separated user roles into ENUM rather than multiple boolean fields
- Ensured all attributes are atomic

### Step 2: Eliminate Partial Dependencies (2NF)
- Used UUID primary keys for all tables
- Verified all non-key attributes depend on the full primary key

### Step 3: Eliminate Transitive Dependencies (3NF)
- Reviewed all attributes for indirect dependencies
- Confirmed no attribute depends on another non-key attribute

## Final Schema Validation

The final database schema achieves 3NF with the following characteristics:
- ✅ All tables in 1NF (atomic values, unique records)
- ✅ All tables in 2NF (no partial dependencies)
- ✅ All tables in 3NF (no transitive dependencies)

## Performance Considerations

While maintaining 3NF, we made conscious decisions for performance:
1. **Calculated Fields**: Storing `total_price` in Booking table for query performance
2. **Denormalization**: Keeping location as text field rather than separate table for simplicity

These decisions balance normalization principles with practical performance requirements.