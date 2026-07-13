CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    role VARCHAR(20) NOT NULL, -- customer, worker, admin
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(150),
    password_hash TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Districts
CREATE TABLE IF NOT EXISTS districts (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL
);

-- Trades
CREATE TABLE IF NOT EXISTS trades (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    is_active BOOLEAN DEFAULT true
);

-- Worker Profiles
CREATE TABLE IF NOT EXISTS worker_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    bio TEXT,
    years_experience INT DEFAULT 0,
    base_daily_rate DECIMAL(10,2),
    verification_status VARCHAR(20) DEFAULT 'pending',
    nic_number VARCHAR(50),
    selfie_url TEXT,
    profile_photo_url TEXT,
    avg_rating DECIMAL(3,2) DEFAULT 0,
    total_reviews INT DEFAULT 0,
    jobs_completed INT DEFAULT 0,
    district_id INT REFERENCES districts(id),
    latitude DECIMAL(10,7),
    longitude DECIMAL(10,7),
    is_available BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Customer Profiles
CREATE TABLE IF NOT EXISTS customer_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    customer_type VARCHAR(20) DEFAULT 'homeowner',
    company_name VARCHAR(150),
    address TEXT,
    district_id INT REFERENCES districts(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Worker Trades (Many-to-Many)
CREATE TABLE IF NOT EXISTS worker_trades (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    worker_profile_id UUID REFERENCES worker_profiles(id) ON DELETE CASCADE,
    trade_id INT REFERENCES trades(id) ON DELETE CASCADE,
    skill_level VARCHAR(20) DEFAULT 'junior',
    years_experience INT
);

-- Jobs
CREATE TABLE IF NOT EXISTS jobs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    customer_id UUID REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    trade_id INT REFERENCES trades(id),
    district_id INT REFERENCES districts(id),
    address TEXT,
    latitude DECIMAL(10,7),
    longitude DECIMAL(10,7),
    budget_min DECIMAL(10,2),
    budget_max DECIMAL(10,2),
    start_date DATE,
    urgency VARCHAR(20) DEFAULT 'normal',
    status VARCHAR(30) DEFAULT 'open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
