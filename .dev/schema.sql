-- Database Schema Updates
-- Version: 1.1.7
-- Date: 2026-12-26

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_097
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 480,
    max_connections = 65,
    updated_at = NOW()
WHERE env = 'production';
