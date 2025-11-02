-- Drop existing tables if they exist
DROP TABLE IF EXISTS skin_conditions;
DROP TABLE IF EXISTS condition_remedies;
DROP TABLE IF EXISTS user_history;

-- Create skin_conditions table
CREATE TABLE skin_conditions (
    condition_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    common_symptoms TEXT NOT NULL,
    treatment TEXT NOT NULL,
    image_path VARCHAR(255)
);

-- Create condition_remedies table
CREATE TABLE condition_remedies (
    remedy_id INT AUTO_INCREMENT PRIMARY KEY,
    condition_id INT,
    remedy_type ENUM('medical', 'home_remedy') NOT NULL,
    description TEXT NOT NULL,
    precautions TEXT,
    FOREIGN KEY (condition_id) REFERENCES skin_conditions(condition_id)
);

-- Create user_history table
CREATE TABLE user_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    condition_id INT,
    analysis_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_notes TEXT,
    image_path VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES admin(id),
    FOREIGN KEY (condition_id) REFERENCES skin_conditions(condition_id)
);

-- Insert sample data for common skin conditions
INSERT INTO skin_conditions (name, description, common_symptoms, treatment) VALUES
('Acne', 'A skin condition that occurs when hair follicles become clogged with oil and dead skin cells.', 'Whiteheads, blackheads, pimples, oily skin, possible scarring', '1. Cleanse skin gently with a mild cleanser\n2. Use over-the-counter treatments with benzoyl peroxide or salicylic acid\n3. Avoid picking or squeezing pimples\n4. Consider prescription medications for severe cases'),
('Eczema', 'A condition that makes your skin red and itchy, common in children but can occur at any age.', 'Dry skin, itching, red to brownish-gray patches, small raised bumps', '1. Moisturize regularly\n2. Use medicated creams or ointments\n3. Avoid harsh soaps and detergents\n4. Use a humidifier in dry weather'),
('Psoriasis', 'A chronic autoimmune condition that causes the rapid build-up of skin cells.', 'Red patches of skin covered with thick, silvery scales, dry cracked skin, itching, burning', '1. Topical treatments (corticosteroids, vitamin D analogues)\n2. Light therapy\n3. Oral or injected medications\n4. Maintain a healthy lifestyle'),
('Rosacea', 'A common skin condition that causes redness and visible blood vessels in your face.', 'Facial redness, swollen red bumps, eye problems, enlarged nose', '1. Identify and avoid triggers (spicy foods, alcohol, sun exposure)\n2. Use gentle skin care products\n3. Prescription medications\n4. Laser treatment for visible blood vessels'),
('Hives', 'A skin reaction that causes itchy welts.', 'Raised red or skin-colored welts, itching, swelling, pain or warmth', '1. Avoid known triggers\n2. Take antihistamines\n3. Apply cool compresses\n4. Wear loose, smooth-textured cotton clothing');

-- Insert sample remedies
INSERT INTO condition_remedies (condition_id, remedy_type, description, precautions) VALUES
(1, 'medical', 'Topical treatments containing benzoyl peroxide, salicylic acid, or retinoids.', 'Avoid excessive washing, use non-comedogenic products'),
(1, 'home_remedy', 'Apply tea tree oil or honey mask to affected areas.', 'Do a patch test first, avoid if allergic'),
(2, 'medical', 'Topical corticosteroids and oral antihistamines for severe itching.', 'Moisturize regularly, avoid harsh soaps'),
(3, 'medical', 'Topical treatments, light therapy, and oral or injected medications.', 'Avoid triggers like stress and smoking'),
(4, 'medical', 'Prescription creams and oral antibiotics.', 'Avoid spicy food, alcohol, and extreme temperatures'),
(5, 'medical', 'Antihistamines and anti-itch medications.', 'Identify and avoid triggers like certain foods or medications');
