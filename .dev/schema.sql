-- Database Schema Updates
-- Version: 1.0.7
-- Date: 2027-01-01

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_522
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 480,
    max_connections = 45,
    updated_at = NOW()
WHERE env = 'production';
