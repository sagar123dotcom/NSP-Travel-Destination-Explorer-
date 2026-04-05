-- MySQL Database Schema for TDE (Tourest Traveller Experiences)
-- Database: tde_experiences

CREATE DATABASE IF NOT EXISTS tde_experiences;
USE tde_experiences;

-- Table: travellers (users who submit experiences)
CREATE TABLE IF NOT EXISTS travellers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: experiences (traveller experiences/stories)
CREATE TABLE IF NOT EXISTS experiences (
    id INT AUTO_INCREMENT PRIMARY KEY,
    traveller_id INT,
    full_name VARCHAR(100) NOT NULL,
    location VARCHAR(150) NOT NULL,
    rating TINYINT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    experience_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (traveller_id) REFERENCES travellers(id) ON DELETE SET NULL
);

-- Table: destinations (travel destinations)
CREATE TABLE IF NOT EXISTS destinations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    description TEXT,
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample destinations
INSERT INTO destinations (name, country, description, image_url) VALUES
('Malé', 'Maldives', 'Capital city known for beaches and diving', 'images/maldives.jpg'),
('Bangkok', 'Thailand', 'Vibrant capital with temples and markets', 'images/bangkok.jpg'),
('Kuala Lumpur', 'Malaysia', 'Modern city with iconic Petronas Towers', 'images/kuala-lumpur.jpg'),
('Kathmandu', 'Nepal', 'Gateway to Himalayan adventures', 'images/kathmandu.jpg'),
('Jakarta', 'Indonesia', 'Bustling capital of Indonesia', 'images/jakarta.jpg');