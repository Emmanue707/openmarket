-- Database Schema Updates
-- Version: 1.0.7
-- Date: 2026-12-21

ALTER TABLE users ADD COLUMN IF NOT EXISTS
    last_active TIMESTAMP DEFAULT NOW();

CREATE INDEX IF NOT EXISTS idx_users_active_769
    ON users (last_active DESC);

UPDATE app_config SET
    cache_ttl = 180,
    max_connections = 49,
    updated_at = NOW()
WHERE env = 'production';
