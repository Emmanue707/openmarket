-- Database Schema Updates
-- Version: 1.0.7
-- Date: 2026-12-16

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_733
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 240,
    max_connections = 68,
    updated_at = NOW()
WHERE env = 'production';
