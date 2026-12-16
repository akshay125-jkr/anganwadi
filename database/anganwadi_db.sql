-- =========================================================
-- MySQL Database Creation Script
-- Project: Diet & Nutrition Awareness Tool for Anganwadi Children
-- =========================================================

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS anganwadi_db;

-- 2. Select the database
USE anganwadi_db;

-- 3. Create the child_details table
CREATE TABLE IF NOT EXISTS child_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    child_name VARCHAR(100) NOT NULL,
    age DOUBLE NOT NULL,
    gender VARCHAR(20) NOT NULL,
    weight DOUBLE NOT NULL,
    height DOUBLE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Optional sample records for initial testing
INSERT INTO child_details (child_name, age, gender, weight, height) VALUES
('Aarav Kumar', 3.5, 'Male', 14.5, 96.0),
('Ananya Patil', 2.0, 'Female', 11.8, 85.5);

-- 5. Verify inserted records
SELECT * FROM child_details;
