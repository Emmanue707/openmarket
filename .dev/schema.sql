-- Database Schema Updates
-- Version: 1.1.7
-- Date: 2026-12-31

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_879
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 360,
    max_connections = 45,
    updated_at = NOW()
WHERE env = 'production';
