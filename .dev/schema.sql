-- Database Schema Updates
-- Version: 1.1.7
-- Date: 2026-12-31

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_019
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 60,
    max_connections = 20,
    updated_at = NOW()
WHERE env = 'production';
