-- =============================================================================
-- BMS2 - Building Management System
-- Initial Seed Data for Development & Testing
-- =============================================================================
-- Default password for all 3 users is: Password123!
-- (Pre-hashed with bcrypt, 10 rounds of salt)
-- =============================================================================

USE bms_db;

-- Clear any existing seed records to allow clean re-runs
DELETE FROM users WHERE email IN ('admin@bms.local', 'staff@bms.local', 'viewer@bms.local');

INSERT INTO users (name, email, password_hash, role, is_active)
VALUES 
  (
    'System Admin', 
    'admin@bms.local', 
    '$2b$10$rWZoZ0ROLBrl15nAGzmf1OEa8A.MmwJQCXLXJGQN04nj3soX7nXHC', 
    'admin', 
    1
  ),
  (
    'Building Operator', 
    'staff@bms.local', 
    '$2b$10$rWZoZ0ROLBrl15nAGzmf1OEa8A.MmwJQCXLXJGQN04nj3soX7nXHC', 
    'staff', 
    1
  ),
  (
    'Campus Guest', 
    'viewer@bms.local', 
    '$2b$10$rWZoZ0ROLBrl15nAGzmf1OEa8A.MmwJQCXLXJGQN04nj3soX7nXHC', 
    'viewer', 
    1
  );
