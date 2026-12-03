CREATE TABLE IF NOT EXISTS l4d2_chatlog_joins (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    joined_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    server_id VARCHAR(64) NOT NULL DEFAULT '',
    player_name VARCHAR(128) NOT NULL DEFAULT '',
    steamid64 VARCHAR(32) NOT NULL DEFAULT '',
    accountid BIGINT NOT NULL DEFAULT 0,
    ip_address VARCHAR(45) NOT NULL DEFAULT '',
    country VARCHAR(64) NOT NULL DEFAULT ''
);
CREATE INDEX IF NOT EXISTS idx_l4d2_chatlog_joins_joined_at ON l4d2_chatlog_joins (joined_at);
CREATE INDEX IF NOT EXISTS idx_l4d2_chatlog_joins_steamid64 ON l4d2_chatlog_joins (steamid64);
CREATE INDEX IF NOT EXISTS idx_l4d2_chatlog_joins_accountid ON l4d2_chatlog_joins (accountid);
CREATE INDEX IF NOT EXISTS idx_l4d2_chatlog_joins_ip_address ON l4d2_chatlog_joins (ip_address);
