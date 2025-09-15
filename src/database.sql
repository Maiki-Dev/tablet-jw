-- ==================================================
-- AC CORE Tablet System - Database Schema
-- ==================================================
-- Compatible with: ESX, QB-Core, and Standalone modes
-- Created for FiveM servers
-- ==================================================

-- ==================================================
-- CORE TABLET TABLES
-- ==================================================

-- Messages System
CREATE TABLE IF NOT EXISTS `ac_tablet_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender` varchar(50) NOT NULL,
  `sender_name` varchar(100) DEFAULT NULL,
  `receiver` varchar(50) NOT NULL,
  `receiver_name` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `timestamp` datetime DEFAULT CURRENT_TIMESTAMP,
  `read_status` tinyint(1) DEFAULT 0,
  `deleted_by_sender` tinyint(1) DEFAULT 0,
  `deleted_by_receiver` tinyint(1) DEFAULT 0,
  `message_type` enum('personal','group','system','emergency') DEFAULT 'personal',
  `metadata` longtext DEFAULT NULL CHECK (json_valid(`metadata`)),
  PRIMARY KEY (`id`),
  KEY `idx_sender` (`sender`),
  KEY `idx_receiver` (`receiver`),
  KEY `idx_timestamp` (`timestamp`),
  KEY `idx_read_status` (`read_status`),
  KEY `idx_message_type` (`message_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bank Transactions
CREATE TABLE IF NOT EXISTS `ac_tablet_bank_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_identifier` varchar(50) NOT NULL,
  `transaction_type` enum('deposit','withdraw','transfer_in','transfer_out','purchase','salary','fine','tax') NOT NULL,
  `amount` bigint(20) NOT NULL,
  `balance_before` bigint(20) DEFAULT NULL,
  `balance_after` bigint(20) DEFAULT NULL,
  `target_identifier` varchar(50) DEFAULT NULL,
  `target_name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `reference_id` varchar(100) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL CHECK (json_valid(`metadata`)),
  `timestamp` datetime DEFAULT CURRENT_TIMESTAMP,
  `processed_by` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_player_identifier` (`player_identifier`),
  KEY `idx_transaction_type` (`transaction_type`),
  KEY `idx_timestamp` (`timestamp`),
  KEY `idx_target_identifier` (`target_identifier`),
  KEY `idx_reference_id` (`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- User Settings
CREATE TABLE IF NOT EXISTS `ac_tablet_settings` (
  `player_identifier` varchar(50) NOT NULL,
  `notifications` tinyint(1) DEFAULT 1,
  `sound` tinyint(1) DEFAULT 1,
  `theme` enum('light','dark','auto') DEFAULT 'dark',
  `language` varchar(10) DEFAULT 'en',
  `privacy_mode` tinyint(1) DEFAULT 0,
  `auto_backup` tinyint(1) DEFAULT 1,
  `message_preview` tinyint(1) DEFAULT 1,
  `location_sharing` tinyint(1) DEFAULT 0,
  `emergency_contacts` longtext DEFAULT NULL CHECK (json_valid(`emergency_contacts`)),
  `custom_settings` longtext DEFAULT NULL CHECK (json_valid(`custom_settings`)),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`player_identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==================================================
-- EXTENDED FUNCTIONALITY TABLES
-- ==================================================

-- Contacts System
CREATE TABLE IF NOT EXISTS `ac_tablet_contacts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(50) NOT NULL,
  `contact_identifier` varchar(50) NOT NULL,
  `contact_name` varchar(100) NOT NULL,
  `contact_phone` varchar(20) DEFAULT NULL,
  `contact_type` enum('personal','business','emergency','organization') DEFAULT 'personal',
  `is_favorite` tinyint(1) DEFAULT 0,
  `is_blocked` tinyint(1) DEFAULT 0,
  `notes` text DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_owner` (`owner`),
  KEY `idx_contact_identifier` (`contact_identifier`),
  KEY `idx_contact_type` (`contact_type`),
  KEY `idx_is_favorite` (`is_favorite`),
  UNIQUE KEY `unique_contact` (`owner`,`contact_identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- GPS Waypoints & Locations
CREATE TABLE IF NOT EXISTS `ac_tablet_locations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_identifier` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float DEFAULT NULL,
  `location_type` enum('waypoint','property','business','landmark','emergency','custom') DEFAULT 'waypoint',
  `is_public` tinyint(1) DEFAULT 0,
  `is_favorite` tinyint(1) DEFAULT 0,
  `icon` varchar(50) DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_identifier` (`player_identifier`),
  KEY `idx_location_type` (`location_type`),
  KEY `idx_is_public` (`is_public`),
  KEY `idx_coordinates` (`x`,`y`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Notifications System
CREATE TABLE IF NOT EXISTS `ac_tablet_notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_identifier` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `notification_type` enum('info','success','warning','error','system','job','emergency') DEFAULT 'info',
  `priority` enum('low','normal','high','urgent') DEFAULT 'normal',
  `is_read` tinyint(1) DEFAULT 0,
  `is_persistent` tinyint(1) DEFAULT 0,
  `action_data` longtext DEFAULT NULL CHECK (json_valid(`action_data`)),
  `expires_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `read_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_player_identifier` (`player_identifier`),
  KEY `idx_notification_type` (`notification_type`),
  KEY `idx_is_read` (`is_read`),
  KEY `idx_priority` (`priority`),
  KEY `idx_expires_at` (`expires_at`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Job Applications & Management
CREATE TABLE IF NOT EXISTS `ac_tablet_job_applications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_identifier` varchar(50) NOT NULL,
  `player_name` varchar(100) NOT NULL,
  `job_name` varchar(50) NOT NULL,
  `job_label` varchar(100) NOT NULL,
  `application_data` longtext DEFAULT NULL CHECK (json_valid(`application_data`)),
  `status` enum('pending','approved','rejected','cancelled') DEFAULT 'pending',
  `reviewed_by` varchar(50) DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `submitted_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `reviewed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_player_identifier` (`player_identifier`),
  KEY `idx_job_name` (`job_name`),
  KEY `idx_status` (`status`),
  KEY `idx_submitted_at` (`submitted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Emergency Services Integration
CREATE TABLE IF NOT EXISTS `ac_tablet_emergency_calls` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `caller_identifier` varchar(50) NOT NULL,
  `caller_name` varchar(100) DEFAULT NULL,
  `call_type` enum('police','medical','fire','general') NOT NULL,
  `priority` enum('low','medium','high','critical') DEFAULT 'medium',
  `location_x` float DEFAULT NULL,
  `location_y` float DEFAULT NULL,
  `location_z` float DEFAULT NULL,
  `description` text NOT NULL,
  `status` enum('active','assigned','resolved','cancelled') DEFAULT 'active',
  `assigned_to` varchar(50) DEFAULT NULL,
  `resolved_by` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `assigned_at` datetime DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_caller_identifier` (`caller_identifier`),
  KEY `idx_call_type` (`call_type`),
  KEY `idx_status` (`status`),
  KEY `idx_priority` (`priority`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Property Management
CREATE TABLE IF NOT EXISTS `ac_tablet_property_management` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `property_id` varchar(50) NOT NULL,
  `owner_identifier` varchar(50) NOT NULL,
  `property_name` varchar(100) NOT NULL,
  `property_type` enum('house','apartment','garage','business','warehouse') NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `purchase_price` bigint(20) DEFAULT NULL,
  `current_value` bigint(20) DEFAULT NULL,
  `monthly_tax` int(11) DEFAULT 0,
  `last_tax_payment` datetime DEFAULT NULL,
  `is_locked` tinyint(1) DEFAULT 1,
  `access_list` longtext DEFAULT NULL CHECK (json_valid(`access_list`)),
  `metadata` longtext DEFAULT NULL CHECK (json_valid(`metadata`)),
  `purchased_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_property_id` (`property_id`),
  KEY `idx_owner_identifier` (`owner_identifier`),
  KEY `idx_property_type` (`property_type`),
  UNIQUE KEY `unique_property` (`property_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Organization/Gang Management
CREATE TABLE IF NOT EXISTS `ac_tablet_organizations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `org_name` varchar(100) NOT NULL,
  `org_label` varchar(100) NOT NULL,
  `org_type` enum('gang','organization','business','government') DEFAULT 'organization',
  `leader_identifier` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `member_count` int(11) DEFAULT 0,
  `bank_account` bigint(20) DEFAULT 0,
  `territory` longtext DEFAULT NULL CHECK (json_valid(`territory`)),
  `settings` longtext DEFAULT NULL CHECK (json_valid(`settings`)),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_org_name` (`org_name`),
  KEY `idx_leader_identifier` (`leader_identifier`),
  KEY `idx_org_type` (`org_type`),
  UNIQUE KEY `unique_org_name` (`org_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `ac_tablet_organization_members` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `org_id` int(11) NOT NULL,
  `player_identifier` varchar(50) NOT NULL,
  `player_name` varchar(100) NOT NULL,
  `rank` varchar(50) DEFAULT 'member',
  `permissions` longtext DEFAULT NULL CHECK (json_valid(`permissions`)),
  `contribution` bigint(20) DEFAULT 0,
  `joined_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_player_identifier` (`player_identifier`),
  KEY `idx_rank` (`rank`),
  UNIQUE KEY `unique_member` (`org_id`,`player_identifier`),
  CONSTRAINT `fk_org_members_org` FOREIGN KEY (`org_id`) REFERENCES `ac_tablet_organizations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==================================================
-- SYSTEM CONFIGURATION TABLES
-- ==================================================

-- Tablet System Configuration
CREATE TABLE IF NOT EXISTS `ac_tablet_config` (
  `config_key` varchar(100) NOT NULL,
  `config_value` longtext NOT NULL,
  `config_type` enum('string','number','boolean','json','array') DEFAULT 'string',
  `description` text DEFAULT NULL,
  `is_public` tinyint(1) DEFAULT 0,
  `updated_by` varchar(50) DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`config_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Audit Log for Security
CREATE TABLE IF NOT EXISTS `ac_tablet_audit_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_identifier` varchar(50) NOT NULL,
  `action` varchar(100) NOT NULL,
  `target_table` varchar(50) DEFAULT NULL,
  `target_id` varchar(50) DEFAULT NULL,
  `old_data` longtext DEFAULT NULL CHECK (json_valid(`old_data`)),
  `new_data` longtext DEFAULT NULL CHECK (json_valid(`new_data`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_identifier` (`player_identifier`),
  KEY `idx_action` (`action`),
  KEY `idx_target_table` (`target_table`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==================================================
-- DEFAULT CONFIGURATION DATA
-- ==================================================

-- Insert default system configuration
INSERT IGNORE INTO `ac_tablet_config` (`config_key`, `config_value`, `config_type`, `description`, `is_public`) VALUES
('system_name', 'AC CORE Tablet', 'string', 'System display name', 1),
('version', '1.0.0', 'string', 'Current system version', 1),
('max_message_length', '500', 'number', 'Maximum message character length', 0),
('message_retention_days', '30', 'number', 'Days to keep messages before auto-deletion', 0),
('max_bank_transfer', '50000', 'number', 'Maximum bank transfer amount', 0),
('bank_transfer_cooldown', '5', 'number', 'Bank transfer cooldown in seconds', 0),
('enable_gps', 'true', 'boolean', 'Enable GPS functionality', 0),
('enable_emergency_calls', 'true', 'boolean', 'Enable emergency call system', 0),
('maintenance_mode', 'false', 'boolean', 'System maintenance mode', 0),
('allowed_apps', '["messages","banking","gps","contacts","emergency","jobs","properties","organizations"]', 'json', 'List of enabled applications', 0);

-- Insert sample emergency contacts
INSERT IGNORE INTO `ac_tablet_contacts` (`owner`, `contact_identifier`, `contact_name`, `contact_phone`, `contact_type`, `is_favorite`) VALUES
('system', 'police', 'Police Department', '911', 'emergency', 1),
('system', 'medical', 'Medical Services', '911', 'emergency', 1),
('system', 'fire', 'Fire Department', '911', 'emergency', 1),
('system', 'taxi', 'Taxi Service', '555-TAXI', 'business', 0),
('system', 'mechanic', 'Mechanic Service', '555-MECH', 'business', 0);

-- Insert sample locations
INSERT IGNORE INTO `ac_tablet_locations` (`player_identifier`, `name`, `description`, `x`, `y`, `z`, `location_type`, `is_public`, `icon`) VALUES
('system', 'City Hall', 'Government building and services', -544.7, -204.1, 37.6, 'landmark', 1, 'government'),
('system', 'Police Station', 'Los Santos Police Department', 428.9, -984.5, 30.7, 'emergency', 1, 'police'),
('system', 'Hospital', 'Pillbox Hill Medical Center', 298.6, -584.5, 43.3, 'emergency', 1, 'hospital'),
('system', 'Airport', 'Los Santos International Airport', -1037.0, -2737.6, 20.2, 'landmark', 1, 'plane'),
('system', 'Bank', 'Fleeca Bank Main Branch', 147.0, -1036.2, 29.3, 'business', 1, 'bank');

-- ==================================================
-- INDEXES FOR PERFORMANCE OPTIMIZATION
-- ==================================================

-- Additional composite indexes for common queries
CREATE INDEX IF NOT EXISTS `idx_messages_unread` ON `ac_tablet_messages` (`receiver`, `read_status`, `timestamp`);
CREATE INDEX IF NOT EXISTS `idx_transactions_player_type` ON `ac_tablet_bank_transactions` (`player_identifier`, `transaction_type`, `timestamp`);
CREATE INDEX IF NOT EXISTS `idx_notifications_player_unread` ON `ac_tablet_notifications` (`player_identifier`, `is_read`, `priority`);
CREATE INDEX IF NOT EXISTS `idx_contacts_owner_type` ON `ac_tablet_contacts` (`owner`, `contact_type`, `is_favorite`);
CREATE INDEX IF NOT EXISTS `idx_locations_public_type` ON `ac_tablet_locations` (`is_public`, `location_type`);

-- ==================================================
-- CLEANUP PROCEDURES (Optional)
-- ==================================================

-- Procedure to clean old messages
DELIMITER ;;
CREATE PROCEDURE IF NOT EXISTS `CleanOldTabletMessages`()
BEGIN
    DECLARE message_retention_days INT DEFAULT 30;
    
    -- Get retention setting from config
    SELECT CAST(config_value AS UNSIGNED) INTO message_retention_days 
    FROM ac_tablet_config 
    WHERE config_key = 'message_retention_days' 
    LIMIT 1;
    
    -- Delete old messages
    DELETE FROM ac_tablet_messages 
    WHERE timestamp < DATE_SUB(NOW(), INTERVAL message_retention_days DAY)
    AND deleted_by_sender = 1 
    AND deleted_by_receiver = 1;
    
    -- Delete old notifications
    DELETE FROM ac_tablet_notifications 
    WHERE expires_at IS NOT NULL 
    AND expires_at < NOW();
    
    SELECT CONCAT('Cleaned messages older than ', message_retention_days, ' days') AS result;
END;;
DELIMITER ;

-- Procedure to update organization member count
DELIMITER ;;
CREATE PROCEDURE IF NOT EXISTS `UpdateOrgMemberCount`(IN org_id INT)
BEGIN
    UPDATE ac_tablet_organizations 
    SET member_count = (
        SELECT COUNT(*) 
        FROM ac_tablet_organization_members 
        WHERE ac_tablet_organization_members.org_id = org_id
    )
    WHERE id = org_id;
END;;
DELIMITER ;

-- ==================================================
-- TRIGGERS FOR DATA INTEGRITY
-- ==================================================

-- Trigger to update organization member count
DELIMITER ;;
CREATE TRIGGER IF NOT EXISTS `tr_org_member_insert` 
    AFTER INSERT ON `ac_tablet_organization_members`
    FOR EACH ROW
BEGIN
    CALL UpdateOrgMemberCount(NEW.org_id);
END;;

CREATE TRIGGER IF NOT EXISTS `tr_org_member_delete` 
    AFTER DELETE ON `ac_tablet_organization_members`
    FOR EACH ROW
BEGIN
    CALL UpdateOrgMemberCount(OLD.org_id);
END;;
DELIMITER ;

-- ==================================================
-- SAMPLE DATA FOR TESTING (Optional)
-- ==================================================

-- Uncomment the following section if you want sample data for testing

/*
-- Sample messages
INSERT IGNORE INTO `ac_tablet_messages` (`sender`, `sender_name`, `receiver`, `receiver_name`, `subject`, `message`, `message_type`) VALUES
('system', 'System Administrator', 'test_player', 'Test Player', 'Welcome!', 'Welcome to the AC CORE Tablet System! This is your first message.', 'system'),
('police_001', 'Officer Johnson', 'test_player', 'Test Player', 'Traffic Citation', 'You have received a traffic citation. Please pay the fine through the banking app.', 'system');

-- Sample bank transactions
INSERT IGNORE INTO `ac_tablet_bank_transactions` (`player_identifier`, `transaction_type`, `amount`, `description`) VALUES
('test_player', 'deposit', 5000, 'Initial deposit'),
('test_player', 'transfer_in', 2500, 'Transfer from John Doe'),
('test_player', 'purchase', -150, 'Coffee Shop Purchase');

-- Sample notifications
INSERT IGNORE INTO `ac_tablet_notifications` (`player_identifier`, `title`, `message`, `notification_type`, `priority`) VALUES
('test_player', 'System Update', 'The tablet system has been updated to version 1.0.0', 'system', 'normal'),
('test_player', 'New Message', 'You have received a new message from Officer Johnson', 'info', 'normal');
*/

-- ==================================================
-- COMPLETION MESSAGE
-- ==================================================

SELECT 'AC CORE Tablet Database Schema has been successfully created!' AS status,
       'All tables, indexes, and procedures are now ready for use.' AS message,
       NOW() AS created_at;