
# FSD-019 – Relational Database Concepts for the Portal

## Project Title
Learn Relational Database Concepts for the Portal

## Objective
To design a relational database for a service booking portal by identifying entities, attributes, primary keys, foreign keys, and relationships.

## Database Entities

### 1. Users
Stores customer and staff information.

Attributes:
- user_id (Primary Key)
- name
- email
- phone
- role_id (Foreign Key)

### 2. Roles
Stores user roles such as Admin, Customer, and Service Provider.

Attributes:
- role_id (Primary Key)
- role_name

### 3. Services
Stores available services.

Attributes:
- service_id (Primary Key)
- service_name
- description
- price

### 4. Bookings
Stores customer service booking details.

Attributes:
- booking_id (Primary Key)
- user_id (Foreign Key)
- service_id (Foreign Key)
- booking_date
- booking_time
- booking_status

### 5. Booking_Status_History
Stores the history of booking status changes.

Attributes:
- history_id (Primary Key)
- booking_id (Foreign Key)
- status
- changed_at
- remarks

## Relationships

1. One Role can belong to many Users.
2. One User can create many Bookings.
3. One Service can have many Bookings.
4. One Booking can have many Status History records.

## Primary Keys (PK)
Primary keys uniquely identify each record in a table.

- Roles: role_id
- Users: user_id
- Services: service_id
- Bookings: booking_id
- Booking_Status_History: history_id

## Foreign Keys (FK)

- Users.role_id references Roles.role_id.
- Bookings.user_id references Users.user_id.
- Bookings.service_id references Services.service_id.
- Booking_Status_History.booking_id references Bookings.booking_id.

## Why Relational Database Design?

Repeated data should not be stored in one text field because it causes data duplication, update problems, and difficulties when searching or filtering records.

Relationships should use primary and foreign keys because they maintain data integrity and connect related records correctly.

## Normalization

- First Normal Form (1NF): Each column stores a single value.
- Second Normal Form (2NF): Every non-key attribute depends on the complete primary key.
- Third Normal Form (3NF): Non-key attributes depend only on the primary key.

## Testing Requirements

The database design supports the following queries:

1. Customer Booking History – View all bookings made by a customer.
2. Daily Booking List – View bookings scheduled for a particular date.
3. Service Booking Count – Count how many times each service has been booked.

## Technologies Used
- Relational Database Concepts
- SQL
- MySQL

## Expected Output
A structured relational database with five connected tables, primary keys, foreign keys, and relationships for managing service bookings.

## Conclusion
This project demonstrates relational database design, data integrity, normalization, and SQL query concepts for a service booking portal.

## Author
FSD-019 Student Project

## Database Relationship Diagram Explanation

1. Roles and Users:
   One role can be assigned to many users.
   Relationship: One-to-Many.

2. Users and Bookings:
   One customer can create multiple bookings.
   Relationship: One-to-Many.

3. Services and Bookings:
   One service can be included in multiple bookings.
   Relationship: One-to-Many.

4. Bookings and Booking Status History:
   One booking can have multiple status history records.
   Relationship: One-to-Many.

## Importance of Primary Keys and Foreign Keys

Primary Keys uniquely identify records in each table.

Foreign Keys connect related tables and maintain referential integrity.

## Benefits of Relational Database Design

- Reduces duplicate data.
- Maintains data accuracy.
- Makes searching easier.
- Supports efficient reporting.
- Maintains relationships between records.

