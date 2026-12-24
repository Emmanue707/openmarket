-- Database Schema Updates
-- Version: 1.0.7
-- Date: 2026-12-25

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_317
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 420,
    max_connections = 34,
    updated_at = NOW()
WHERE env = 'production';
