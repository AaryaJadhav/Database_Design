-- ==========================================
-- EVENT MANAGEMENT SYSTEM (Part 1 Deliverable)
-- ==========================================
-- Schema: Users, Events, RSVPs
-- Includes constraints, sample data, and validation queries
-- ==========================================

-- Drop tables if they already exist (to avoid conflicts)
DROP TABLE IF EXISTS RSVPs;
DROP TABLE IF EXISTS Events;
DROP TABLE IF EXISTS Users;

-- ================================
-- Create Users Table
-- ================================
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================================
-- Create Events Table
-- ================================
CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL,
    location VARCHAR(100) NOT NULL,
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- ================================
-- Create RSVPs Table
-- ================================
CREATE TABLE RSVPs (
    rsvp_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('Going','Not Going','Maybe')),
    rsvp_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES Events(event_id) ON DELETE CASCADE
);

-- ================================
-- Insert Sample Data: Users
-- ================================
INSERT INTO Users (user_id, username, email, password) VALUES
(1, 'Aarya', 'aarya@example.com', 'password1'),
(2, 'Ravi', 'ravi@example.com', 'password2'),
(3, 'Meena', 'meena@example.com', 'password3'),
(4, 'Suresh', 'suresh@example.com', 'password4'),
(5, 'Priya', 'priya@example.com', 'password5'),
(6, 'Arjun', 'arjun@example.com', 'password6'),
(7, 'Kiran', 'kiran@example.com', 'password7'),
(8, 'Deepa', 'deepa@example.com', 'password8'),
(9, 'Vikram', 'vikram@example.com', 'password9'),
(10, 'Lakshmi', 'lakshmi@example.com', 'password10');

-- ================================
-- Insert Sample Data: Events
-- ================================
INSERT INTO Events (event_id, event_name, event_date, location, created_by) VALUES
(1, 'Tech Conference', '2025-09-10', 'Mumbai', 1),
(2, 'Music Festival', '2025-09-15', 'Delhi', 2),
(3, 'Art Exhibition', '2025-09-20', 'Bangalore', 3),
(4, 'Startup Meetup', '2025-09-25', 'Hyderabad', 4),
(5, 'Marathon', '2025-09-30', 'Chennai', 5);

-- ================================
-- Insert Sample Data: RSVPs
-- ================================
INSERT INTO RSVPs (rsvp_id, user_id, event_id, status) VALUES
(1, 1, 1, 'Going'),
(2, 2, 1, 'Maybe'),
(3, 3, 1, 'Not Going'),
(4, 4, 2, 'Going'),
(5, 5, 2, 'Going'),
(6, 6, 2, 'Maybe'),
(7, 7, 3, 'Going'),
(8, 8, 3, 'Not Going'),
(9, 9, 3, 'Going'),
(10, 10, 3, 'Maybe'),
(11, 1, 4, 'Going'),
(12, 2, 4, 'Going'),
(13, 3, 4, 'Not Going'),
(14, 4, 4, 'Maybe'),
(15, 5, 5, 'Going'),
(16, 6, 5, 'Going'),
(17, 7, 5, 'Maybe'),
(18, 8, 5, 'Not Going'),
(19, 9, 5, 'Going'),
(20, 10, 5, 'Going');

-- ================================
-- Validation Queries
-- ================================
-- View all Users
SELECT * FROM Users;

-- View all Events
SELECT * FROM Events;

-- View all RSVPs
SELECT * FROM RSVPs;

-- Example Join: Who is attending each event?
SELECT u.username, e.event_name, r.status
FROM RSVPs r
JOIN Users u ON r.user_id = u.user_id
JOIN Events e ON r.event_id = e.event_id;
