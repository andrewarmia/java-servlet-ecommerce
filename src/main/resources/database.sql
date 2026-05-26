-- Create database if not exists
CREATE DATABASE IF NOT EXISTS newadvancedproject;
USE newadvancedproject;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert test user
INSERT INTO users (username, email, password, role) 
VALUES ('Test User', 'test@example.com', 'changeme', 'admin')
ON DUPLICATE KEY UPDATE 
    username = 'Test User',
    password = 'changeme',
    role = 'admin'; 