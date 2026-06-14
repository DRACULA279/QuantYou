-- ==========================================
-- QuantYou Initial Schema
-- ==========================================

-- Drop existing tables (development only)

DROP TABLE IF EXISTS journal_extractions CASCADE;
DROP TABLE IF EXISTS journal_entries CASCADE;
DROP TABLE IF EXISTS behavior_events CASCADE;
DROP TABLE IF EXISTS body_measurements CASCADE;
DROP TABLE IF EXISTS body_metrics CASCADE;
DROP TABLE IF EXISTS daily_logs CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- ==========================================
-- USERS
-- ==========================================

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- JOURNAL ENTRIES
-- ==========================================

CREATE TABLE journal_entries (
    id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL
        REFERENCES users(id),

    entry_date DATE NOT NULL,

    entry_text TEXT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- JOURNAL EXTRACTIONS
-- ==========================================

CREATE TABLE journal_extractions (
    id SERIAL PRIMARY KEY,

    journal_entry_id INTEGER NOT NULL
        REFERENCES journal_entries(id)
        ON DELETE CASCADE,

    extracted_data JSONB NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- DAILY LOGS
-- ==========================================

CREATE TABLE daily_logs (
    id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL
        REFERENCES users(id),

    log_date DATE NOT NULL,

    sleep_hours NUMERIC(4,2),

    steps INTEGER,

    water_ml INTEGER,

    calories INTEGER,

    protein_g NUMERIC(6,2),
    carbs_g NUMERIC(6,2),
    fat_g NUMERIC(6,2),

    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE(user_id, log_date)
);

-- ==========================================
-- BODY METRICS
-- ==========================================

CREATE TABLE body_metrics (
    id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL
        REFERENCES users(id),

    measurement_date DATE NOT NULL,

    weight_kg NUMERIC(5,2),

    body_fat_pct NUMERIC(5,2),

    muscle_mass_pct NUMERIC(5,2),

    water_pct NUMERIC(5,2),

    bone_mass_kg NUMERIC(4,2),

    bmi NUMERIC(4,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- BODY MEASUREMENTS
-- ==========================================

CREATE TABLE body_measurements (
    id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL
        REFERENCES users(id),

    measurement_date DATE NOT NULL,

    neck_cm NUMERIC(5,2),
    shoulders_cm NUMERIC(5,2),
    chest_cm NUMERIC(5,2),
    waist_cm NUMERIC(5,2),
    hips_cm NUMERIC(5,2),

    left_arm_cm NUMERIC(5,2),
    right_arm_cm NUMERIC(5,2),

    left_forearm_cm NUMERIC(5,2),
    right_forearm_cm NUMERIC(5,2),

    left_thigh_cm NUMERIC(5,2),
    right_thigh_cm NUMERIC(5,2),

    left_calf_cm NUMERIC(5,2),
    right_calf_cm NUMERIC(5,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- BEHAVIOR EVENTS
-- ==========================================

CREATE TABLE behavior_events (
    id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL
        REFERENCES users(id),

    event_date DATE NOT NULL,

    event_type VARCHAR(50) NOT NULL,

    event_value NUMERIC(10,2),

    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- INDEXES
-- ==========================================

CREATE INDEX idx_daily_logs_user_date
ON daily_logs(user_id, log_date);

CREATE INDEX idx_body_metrics_user_date
ON body_metrics(user_id, measurement_date);

CREATE INDEX idx_body_measurements_user_date
ON body_measurements(user_id, measurement_date);

CREATE INDEX idx_behavior_events_user_date
ON behavior_events(user_id, event_date);

CREATE INDEX idx_journal_entries_user_date
ON journal_entries(user_id, entry_date);


INSERT INTO users (
    name,
    email
)
VALUES (
    'Vikram',
    'founder@quantyou.local'
);


SELECT * FROM users;
