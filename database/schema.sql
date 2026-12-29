-- =============================================================================
-- BMS2 - Building Management System
-- Database Schema Definition (Phase 1: Foundation)
-- =============================================================================

CREATE DATABASE IF NOT EXISTS bms_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE bms_db;

-- -----------------------------------------------------------------------------
-- 1. Table: users
-- Core authentication and role-based access control (RBAC)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(191) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('admin', 'staff', 'viewer') NOT NULL DEFAULT 'viewer',
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_users_email (email),
  INDEX idx_users_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
