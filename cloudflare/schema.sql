CREATE TABLE IF NOT EXISTS reports (
 id TEXT PRIMARY KEY, category TEXT NOT NULL, cell TEXT NOT NULL, severity INTEGER NOT NULL,
 hazard INTEGER NOT NULL DEFAULT 0, reported_at INTEGER NOT NULL, created_at INTEGER NOT NULL,
 device_hash TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'pending',
 trust REAL NOT NULL DEFAULT 0.5, reviewed_at INTEGER, review_note TEXT
);
CREATE INDEX IF NOT EXISTS reports_status_time ON reports(status,created_at DESC);
CREATE INDEX IF NOT EXISTS reports_device_time ON reports(device_hash,created_at DESC);
CREATE INDEX IF NOT EXISTS reports_cell_status ON reports(cell,status);
CREATE TABLE IF NOT EXISTS lighting (
 id TEXT PRIMARY KEY, cell TEXT NOT NULL, label TEXT NOT NULL,
 status TEXT NOT NULL, updated_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS lighting_cell ON lighting(cell,status);
CREATE TABLE IF NOT EXISTS emergencies (
 id TEXT PRIMARY KEY, cell TEXT NOT NULL, created_at INTEGER NOT NULL,
 status TEXT NOT NULL DEFAULT 'active', device_hash TEXT
);
CREATE INDEX IF NOT EXISTS emergencies_time ON emergencies(created_at DESC);
