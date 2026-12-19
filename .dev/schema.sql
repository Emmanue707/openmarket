-- Database Schema Updates
-- Version: 1.1.7
-- Date: 2026-12-20

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_122
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 240,
    max_connections = 37,
    updated_at = NOW()
WHERE env = 'production';
