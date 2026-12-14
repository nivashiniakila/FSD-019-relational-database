
-- FSD-019: Relational Database Design
-- Database: Service Booking Portal

CREATE DATABASE IF NOT EXISTS service_booking_portal;

USE service_booking_portal;

-- 1. Roles Table
CREATE TABLE Roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Users Table
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES Roles(role_id)
);

-- 3. Services Table
CREATE TABLE Services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL
);

-- 4. Bookings Table
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    service_id INT NOT NULL,
    booking_date DATE NOT NULL,
    booking_time TIME NOT NULL,
    booking_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- 5. Booking Status History Table
CREATE TABLE Booking_Status_History (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(255),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

-- Insert Roles
INSERT INTO Roles (role_name) VALUES
('Admin'),
('Customer'),
('Service Provider');

-- Insert Users
INSERT INTO Users (name, email, phone, role_id) VALUES
('Arun Kumar', 'arun@example.com', '9876543210', 2),
('Priya Devi', 'priya@example.com', '9876543211', 2),
('Admin User', 'admin@example.com', '9876543212', 1);

-- Insert Services
INSERT INTO Services (service_name, description, price) VALUES
('Website Development', 'Responsive website creation', 5000.00),
('Logo Design', 'Professional logo designing', 1500.00),
('SEO Optimization', 'Search engine optimization', 2500.00);

-- Insert Bookings
INSERT INTO Bookings
(user_id, service_id, booking_date, booking_time, booking_status)
VALUES
(1, 1, '2026-12-14', '10:00:00', 'Confirmed'),
(1, 2, '2026-12-15', '11:00:00', 'Pending'),
(2, 1, '2026-12-14', '14:00:00', 'Completed');

-- Insert Booking Status History
INSERT INTO Booking_Status_History
(booking_id, status, remarks)
VALUES
(1, 'Pending', 'Booking created'),
(1, 'Confirmed', 'Booking confirmed'),
(2, 'Pending', 'Waiting for confirmation'),
(3, 'Completed', 'Service completed');

-- QUERY 1: Customer Booking History
SELECT
    u.name AS customer_name,
    b.booking_id,
    s.service_name,
    b.booking_date,
    b.booking_time,
    b.booking_status
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Services s ON b.service_id = s.service_id
WHERE u.user_id = 1
ORDER BY b.booking_date DESC;

-- QUERY 2: Daily Booking List
SELECT
    b.booking_id,
    u.name AS customer_name,
    s.service_name,
    b.booking_time,
    b.booking_status
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Services s ON b.service_id = s.service_id
WHERE b.booking_date = '2026-12-14'
ORDER BY b.booking_time;

-- QUERY 3: Service Booking Count
SELECT
    s.service_name,
    COUNT(b.booking_id) AS total_bookings
FROM Services s
LEFT JOIN Bookings b ON s.service_id = b.service_id
GROUP BY s.service_id, s.service_name
ORDER BY total_bookings DESC;

-- QUERY 4: Complete Booking Status History
SELECT
    b.booking_id,
    h.status,
    h.changed_at,
    h.remarks
FROM Booking_Status_History h
JOIN Bookings b ON h.booking_id = b.booking_id
ORDER BY h.booking_id, h.changed_at;
