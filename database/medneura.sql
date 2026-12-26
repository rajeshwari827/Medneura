-- =====================================================
-- MEDNEURA DATABASE
-- Database: medneura
-- Engine: MySQL / MariaDB
-- =====================================================

CREATE DATABASE IF NOT EXISTS medneura
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE medneura;

-- =====================================================
-- 1. USERS
-- Stores login and registration details
-- =====================================================

CREATE TABLE IF NOT EXISTS users (
    user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('patient', 'caregiver', 'admin')
        NOT NULL DEFAULT 'patient',
    account_status ENUM('active', 'inactive', 'blocked')
        NOT NULL DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =====================================================
-- 2. PATIENT PROFILES
-- Additional patient information
-- =====================================================

CREATE TABLE IF NOT EXISTS patient_profiles (
    profile_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL UNIQUE,
    date_of_birth DATE,
    gender ENUM('male', 'female', 'other', 'prefer_not_to_say'),
    blood_group VARCHAR(5),
    address TEXT,
    city VARCHAR(100),
    district VARCHAR(100) DEFAULT 'Rajkot',
    state VARCHAR(100) DEFAULT 'Gujarat',
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_profile_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 3. MEDICAL REPORTS
-- Stores uploaded report information
-- =====================================================

CREATE TABLE IF NOT EXISTS medical_reports (
    report_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    report_title VARCHAR(200) NOT NULL,
    report_type VARCHAR(100),
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50) NOT NULL,
    file_size BIGINT UNSIGNED,
    report_date DATE,
    extracted_text LONGTEXT,
    upload_status ENUM('uploaded', 'processing', 'failed')
        NOT NULL DEFAULT 'uploaded',
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_report_user (user_id),
    INDEX idx_report_date (report_date),

    CONSTRAINT fk_report_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 4. REPORT ANALYSIS
-- Stores AI explanations of medical reports
-- =====================================================

CREATE TABLE IF NOT EXISTS report_analysis (
    analysis_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    report_id BIGINT UNSIGNED NOT NULL,
    analysis_version INT UNSIGNED NOT NULL DEFAULT 1,
    ai_provider VARCHAR(100),
    ai_model VARCHAR(100),
    extracted_parameters LONGTEXT,
    ai_explanation LONGTEXT NOT NULL,
    analysis_status ENUM('completed', 'failed', 'pending')
        NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_analysis_report (report_id),

    CONSTRAINT fk_analysis_report
        FOREIGN KEY (report_id)
        REFERENCES medical_reports(report_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 5. MEDICAL HISTORY
-- Stores patient-reported medical history
-- =====================================================

CREATE TABLE IF NOT EXISTS medical_history (
    history_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    history_type ENUM(
        'disease',
        'allergy',
        'surgery',
        'medication',
        'other'
    ) NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_history_user (user_id),

    CONSTRAINT fk_history_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 6. HEALTH RECORDS
-- Stores health measurements
-- =====================================================

CREATE TABLE IF NOT EXISTS health_records (
    record_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    record_type VARCHAR(100) NOT NULL,
    record_value VARCHAR(100) NOT NULL,
    unit VARCHAR(30),
    recorded_at DATETIME NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_health_user (user_id),
    INDEX idx_health_recorded (recorded_at),

    CONSTRAINT fk_health_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 7. HEALTH INFORMATION
-- Stores educational health content
-- =====================================================

CREATE TABLE IF NOT EXISTS health_information (
    information_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    symptoms TEXT,
    causes TEXT,
    prevention TEXT,
    treatment_information TEXT,
    wellness_tips TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =====================================================
-- 8. HOSPITALS
-- Stores hospital information for Rajkot district
-- =====================================================

CREATE TABLE IF NOT EXISTS hospitals (
    hospital_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    hospital_name VARCHAR(200) NOT NULL,
    hospital_type VARCHAR(100),
    address TEXT NOT NULL,
    area VARCHAR(150),
    city VARCHAR(100) NOT NULL,
    district VARCHAR(100) NOT NULL DEFAULT 'Rajkot',
    state VARCHAR(100) NOT NULL DEFAULT 'Gujarat',
    pincode VARCHAR(10),
    phone VARCHAR(20),
    email VARCHAR(150),
    latitude DECIMAL(10, 7),
    longitude DECIMAL(10, 7),
    website VARCHAR(255),
    verification_status ENUM('pending', 'verified', 'inactive')
        NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_hospital_district (district),
    INDEX idx_hospital_name (hospital_name)
) ENGINE=InnoDB;

-- =====================================================
-- 9. HOSPITAL SERVICES
-- Stores specialties and MA / PMJAY-MA coverage
-- =====================================================

CREATE TABLE IF NOT EXISTS hospital_services (
    service_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    hospital_id BIGINT UNSIGNED NOT NULL,
    service_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_ma_pmjay_covered BOOLEAN NOT NULL DEFAULT FALSE,
    coverage_verified_on DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_service_name (service_name),

    CONSTRAINT fk_service_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(hospital_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 10. AMBULANCE SERVICES
-- Stores ambulance service contact details
-- =====================================================

CREATE TABLE IF NOT EXISTS ambulance_services (
    ambulance_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address TEXT,
    service_area VARCHAR(200),
    city VARCHAR(100),
    district VARCHAR(100) NOT NULL DEFAULT 'Rajkot',
    state VARCHAR(100) NOT NULL DEFAULT 'Gujarat',
    latitude DECIMAL(10, 7),
    longitude DECIMAL(10, 7),
    verification_status ENUM('pending', 'verified', 'inactive')
        NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =====================================================
-- 11. PATIENT HOSPITALS
-- Stores patient's registered hospitals
-- =====================================================

CREATE TABLE IF NOT EXISTS patient_hospitals (
    patient_hospital_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    hospital_id BIGINT UNSIGNED NOT NULL,
    relationship_type ENUM(
        'regular_checkup',
        'preferred',
        'other'
    ) NOT NULL DEFAULT 'regular_checkup',
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_patient_hospital_user (user_id),

    CONSTRAINT fk_patient_hospital_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_patient_hospital_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(hospital_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 12. EMERGENCY ALERTS
-- Stores emergency requests made by patients
-- =====================================================

CREATE TABLE IF NOT EXISTS emergency_alerts (
    alert_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    emergency_description TEXT,
    latitude DECIMAL(10, 7),
    longitude DECIMAL(10, 7),
    manual_location TEXT,
    location_source ENUM('gps', 'manual')
        NOT NULL DEFAULT 'manual',
    consent_to_share_location BOOLEAN NOT NULL DEFAULT FALSE,
    consent_to_share_medical_info BOOLEAN NOT NULL DEFAULT FALSE,
    emergency_contact_phone VARCHAR(20),
    alert_status ENUM(
        'created',
        'notifications_sent',
        'acknowledged',
        'closed',
        'cancelled'
    ) NOT NULL DEFAULT 'created',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    closed_at DATETIME,

    INDEX idx_emergency_user (user_id),
    INDEX idx_emergency_status (alert_status),

    CONSTRAINT fk_emergency_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 13. EMERGENCY NOTIFICATIONS
-- Tracks notification status for each hospital
-- =====================================================

CREATE TABLE IF NOT EXISTS emergency_notifications (
    notification_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    alert_id BIGINT UNSIGNED NOT NULL,
    hospital_id BIGINT UNSIGNED NOT NULL,
    notification_type ENUM(
        'regular_hospital',
        'nearby_hospital'
    ) NOT NULL,
    notification_channel ENUM('sms', 'email', 'other')
        NOT NULL,
    delivery_status ENUM(
        'pending',
        'sent',
        'delivered',
        'acknowledged',
        'failed',
        'no_response'
    ) NOT NULL DEFAULT 'pending',
    provider_reference VARCHAR(255),
    sent_at DATETIME,
    delivered_at DATETIME,
    acknowledged_at DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_notification_alert (alert_id),
    INDEX idx_notification_hospital (hospital_id),

    CONSTRAINT fk_notification_alert
        FOREIGN KEY (alert_id)
        REFERENCES emergency_alerts(alert_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_notification_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(hospital_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- 14. ACTIVITY LOGS
-- Records important application activities
-- =====================================================

CREATE TABLE IF NOT EXISTS activity_logs (
    log_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NULL,
    activity_type VARCHAR(100) NOT NULL,
    activity_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_activity_user (user_id),
    INDEX idx_activity_date (created_at),

    CONSTRAINT fk_activity_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- =====================================================
-- DATABASE CREATION COMPLETED
-- =====================================================

SHOW TABLES;