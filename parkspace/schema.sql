CREATE TABLE IF NOT EXISTS administrators (admin_id INTEGER PRIMARY KEY, name TEXT NOT NULL, email TEXT NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS parking_lots (
 lot_id INTEGER PRIMARY KEY, name TEXT NOT NULL, location TEXT NOT NULL, capacity INTEGER NOT NULL CHECK(capacity > 0),
 hours TEXT NOT NULL, is_closed INTEGER NOT NULL DEFAULT 0 CHECK(is_closed IN (0,1)), closure_notes TEXT NOT NULL DEFAULT ''
);
CREATE TABLE IF NOT EXISTS permit_categories (permit_id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS lot_permits (
 lot_id INTEGER REFERENCES parking_lots(lot_id), permit_id INTEGER REFERENCES permit_categories(permit_id),
 PRIMARY KEY(lot_id, permit_id)
);
CREATE TABLE IF NOT EXISTS availability_updates (
 update_id __IDENTITY__, lot_id INTEGER NOT NULL REFERENCES parking_lots(lot_id),
 admin_id INTEGER NOT NULL REFERENCES administrators(admin_id), available_spaces INTEGER NOT NULL CHECK(available_spaces >= 0),
 recorded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, source TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS lot_change_log (
 change_id __IDENTITY__, lot_id INTEGER NOT NULL REFERENCES parking_lots(lot_id),
 admin_id INTEGER NOT NULL REFERENCES administrators(admin_id), changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 description TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS newest_count ON availability_updates(lot_id, recorded_at DESC, update_id DESC);
