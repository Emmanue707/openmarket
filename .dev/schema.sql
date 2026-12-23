-- Database Schema Updates
-- Version: 1.2.7
-- Date: 2026-12-24

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_304
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 240,
    max_connections = 66,
    updated_at = NOW()
WHERE env = 'production';
