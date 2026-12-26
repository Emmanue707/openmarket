-- Database Schema Updates
-- Version: 1.1.7
-- Date: 2026-12-27

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_270
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 120,
    max_connections = 23,
    updated_at = NOW()
WHERE env = 'production';
