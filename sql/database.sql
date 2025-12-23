-- Buat database
CREATE DATABASE IF NOT EXISTS resep_db;
USE resep_db;

-- Tabel users
CREATE TABLE IF NOT EXISTS users (
    id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20) DEFAULT NULL,
    photo_url VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Index untuk email (mempercepat pencarian)
CREATE INDEX idx_email ON users(email);

-- Insert sample user untuk testing
-- Password: password123 (sudah di-hash dengan bcrypt)
INSERT INTO users (id, name, email, password, created_at) VALUES
('550e8400-e29b-41d4-a716-446655440000', 'Test User', 'test@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NOW());