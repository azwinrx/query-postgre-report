-- 1. Tambahkan kolom deleted_at ke tabel Users
ALTER TABLE users ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL;
CREATE INDEX idx_users_deleted_at ON users(deleted_at); -- Index biar query cepat

-- 2. Tambahkan ke Classrooms
ALTER TABLE classrooms ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL;
CREATE INDEX idx_classrooms_deleted_at ON classrooms(deleted_at);

-- 3. Tambahkan ke Schedules
ALTER TABLE schedules ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL;
CREATE INDEX idx_schedules_deleted_at ON schedules(deleted_at);

-- 4. Tambahkan ke Materials
ALTER TABLE materials ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL;
CREATE INDEX idx_materials_deleted_at ON materials(deleted_at);

-- 5. Tambahkan ke Assignments
ALTER TABLE assignments ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL;
CREATE INDEX idx_assignments_deleted_at ON assignments(deleted_at);

-- 6. Tambahkan ke Announcements
ALTER TABLE announcements ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL;
CREATE INDEX idx_announcements_deleted_at ON announcements(deleted_at);

-- 7. Tambahkan ke Discussions
ALTER TABLE discussions ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL;
CREATE INDEX idx_discussions_deleted_at ON discussions(deleted_at);

-- (Opsional) Tambahkan ke tabel lain jika dirasa perlu
-- Biasanya tabel relasi (pivot) seperti classroom_students tidak butuh soft delete,
-- tapi tergantung kebutuhan aplikasimu.