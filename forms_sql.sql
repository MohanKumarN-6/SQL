CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    email VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    age INTEGER CHECK (age >= 18),
    current_location VARCHAR(255) NOT NULL,
    pronouns VARCHAR(50),
    gender VARCHAR(50),
    sexual_orientation VARCHAR(50),
    preferred_age_group VARCHAR(50),
    preferred_location VARCHAR(255),
    preferred_gender VARCHAR(50),
    height_preference_enabled BOOLEAN DEFAULT FALSE,
    preferred_height VARCHAR(50),
    desired_partner_quality1 TEXT,
    desired_partner_quality2 TEXT,
    desired_partner_quality3 TEXT,
    career_preference TEXT,
    personal_quality1 TEXT,
    personal_quality2 TEXT,
    personal_quality3 TEXT,
    love_language VARCHAR(50),
    attachment_style VARCHAR(50),
    trigger1 TEXT,
    trigger2 TEXT,
    trigger3 TEXT,
    preferred_first_date_type VARCHAR(100),
    marriage_intention BOOLEAN,
    career_status VARCHAR(100),
    availability TEXT,
    
    -- Adding basic validation
    CONSTRAINT valid_age CHECK (age > 0 AND age < 120),
    CONSTRAINT valid_email CHECK (email LIKE '%@%.%')
);

-- Adding indexes for commonly queried fields
CREATE INDEX idx_users_age ON users(age);
CREATE INDEX idx_users_location ON users(current_location);
CREATE INDEX idx_users_gender ON users(gender);
CREATE INDEX idx_users_preferred_gender ON users(preferred_gender);