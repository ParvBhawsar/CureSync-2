-- Full Database Setup for CURE SYNC

-- Drop existing database if it exists
DROP DATABASE IF EXISTS health;

-- Create the database
CREATE DATABASE health;

-- Use the database
USE health;

-- Create admin table
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert default admin user (username: admin, password: admin123)
INSERT INTO admin (username, password) VALUES ('admin', 'admin123');

-- Create skin_conditions table
CREATE TABLE skin_conditions (
    condition_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    common_symptoms TEXT NOT NULL,
    image_path VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create condition_remedies table
CREATE TABLE condition_remedies (
    remedy_id INT AUTO_INCREMENT PRIMARY KEY,
    condition_id INT,
    remedy_type ENUM('medical', 'home_remedy') NOT NULL,
    description TEXT NOT NULL,
    precautions TEXT,
    FOREIGN KEY (condition_id) REFERENCES skin_conditions(condition_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create users table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,  -- Increased length for hashed passwords
    salt VARCHAR(64) NOT NULL,       -- For password hashing
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active BOOLEAN DEFAULT TRUE,
    is_verified BOOLEAN DEFAULT FALSE,
    verification_token VARCHAR(64) UNIQUE,
    token_expiry TIMESTAMP NULL,
    failed_login_attempts INT DEFAULT 0,
    account_locked_until TIMESTAMP NULL,
    reset_token VARCHAR(64) NULL,
    reset_token_expiry TIMESTAMP NULL,
    last_password_change TIMESTAMP NULL,
    INDEX idx_verification_token (verification_token),
    INDEX idx_reset_token (reset_token)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create user_history table
CREATE TABLE user_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    condition_id INT,
    analysis_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_notes TEXT,
    image_path VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (condition_id) REFERENCES skin_conditions(condition_id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample skin conditions
INSERT INTO skin_conditions (name, description, common_symptoms) VALUES
('Acne', 'A skin condition that occurs when hair follicles become clogged with oil and dead skin cells.', 'Whiteheads, blackheads, pimples, oily skin, possible scarring'),
('Eczema', 'A condition that makes your skin red and itchy, common in children but can occur at any age.', 'Dry skin, itching, red to brownish-gray patches, small raised bumps'),
('Psoriasis', 'A chronic autoimmune condition that causes the rapid build-up of skin cells.', 'Red patches of skin covered with thick, silvery scales, dry cracked skin, itching, burning'),
('Rosacea', 'A common skin condition that causes redness and visible blood vessels in your face.', 'Facial redness, swollen red bumps, eye problems, enlarged nose'),
('Hives', 'A skin reaction that causes itchy welts.', 'Raised red or skin-colored welts, itching, swelling, pain or warmth');

-- Insert sample remedies
INSERT INTO condition_remedies (condition_id, remedy_type, description, precautions) VALUES
(1, 'medical', 'Topical treatments containing benzoyl peroxide, salicylic acid, or retinoids.', 'Avoid excessive washing, use non-comedogenic products'),
(1, 'home_remedy', 'Apply tea tree oil or honey mask to affected areas.', 'Do a patch test first, avoid if allergic'),
(2, 'medical', 'Topical corticosteroids and oral antihistamines for severe itching.', 'Moisturize regularly, avoid harsh soaps'),
(3, 'medical', 'Topical treatments, light therapy, and oral or injected medications.', 'Avoid triggers like stress and smoking'),
(4, 'medical', 'Prescription creams and oral antibiotics.', 'Avoid spicy food, alcohol, and extreme temperatures'),
(5, 'medical', 'Antihistamines and anti-itch medications.', 'Identify and avoid triggers like certain foods or medications');

-- Verify all tables were created and have data
SHOW TABLES;
SELECT COUNT(*) as admin_count FROM admin;
SELECT COUNT(*) as conditions_count FROM skin_conditions;
SELECT COUNT(*) as remedies_count FROM condition_remedies;
