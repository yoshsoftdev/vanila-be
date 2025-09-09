/*
 Navicat Premium Data Transfer

 Source Server         : pjvms22
 Source Server Type    : MariaDB
 Source Server Version : 100237
 Source Host           : 192.180.0.61:3306
 Source Schema         : base

 Target Server Type    : MariaDB
 Target Server Version : 100237
 File Encoding         : 65001

 Date: 16/07/2022 22:08:57
 - Simplified for login and roles only
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for access
-- ----------------------------
DROP TABLE IF EXISTS `access`;
CREATE TABLE `access` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6) COMMENT 'Update time',
  `access_name` varchar(255) NOT NULL COMMENT 'Permission name',
  `parent_id` int(11) NOT NULL DEFAULT 0 COMMENT 'Parent ID',
  `scopes` varchar(255) NOT NULL COMMENT 'Permanent scope identification',
  `access_desc` varchar(255) DEFAULT NULL COMMENT 'Permissions description',
  `menu_icon` varchar(255) DEFAULT NULL COMMENT 'Menu icon',
  `access_status` tinyint(1) NOT NULL DEFAULT 1 COMMENT 'True: Enable False: Disable',
  `is_check` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Whether to verify the permissions TRUE to verify that FALSE does not verify',
  `is_menu` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Whether it is the menu TRUE menu FALSE is not the menu',
  PRIMARY KEY (`id`),
  UNIQUE KEY `scopes` (`scopes`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Permissions table';

-- ----------------------------
-- Records of access
-- ----------------------------
BEGIN;
INSERT INTO `access` (`id`, `create_time`, `update_time`, `access_name`, `parent_id`, `scopes`, `access_desc`, `menu_icon`, `access_status`, `is_check`, `is_menu`) VALUES
(1, '2022-05-18 18:28:15.699736', '2022-05-18 18:28:15.699771', 'All Access', 0, 'all', NULL, NULL, 1, 1, 0),
(2, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'User Management', 68, 'user_m', NULL, NULL, 1, 0, 1),
(3, '2022-05-18 18:32:45.768538', '2022-05-19 07:27:43.328990', 'User query', 2, 'user_query', NULL, NULL, 1, 1, 0),
(4, '2022-05-18 18:33:05.634450', '2022-05-18 18:33:05.634498', 'User add', 2, 'user_add', NULL, NULL, 1, 1, 0),
(5, '2022-05-18 18:33:35.677990', '2022-05-18 18:33:35.678038', 'User editor', 2, 'user_update', NULL, NULL, 1, 1, 0),
(6, '2022-05-18 18:33:53.455916', '2022-05-18 18:33:53.455964', 'User delete', 2, 'user_delete', NULL, NULL, 1, 1, 0),
(7, '2022-05-18 18:31:48.630306', '2022-05-18 18:31:48.630354', 'Role Management', 68, 'role_m', NULL, NULL, 1, 0, 1),
(8, '2022-05-18 18:35:16.093767', '2022-05-19 09:15:13.190683', 'Role Query', 7, 'role_query', NULL, NULL, 1, 1, 0),
(9, '2022-05-18 18:35:35.856673', '2022-05-19 09:14:55.453576', 'Role Add', 7, 'role_add', NULL, NULL, 1, 1, 0),
(10, '2022-05-18 18:35:53.266453', '2022-05-19 09:14:41.721341', 'Role Edit', 7, 'role_update', NULL, NULL, 1, 1, 0),
(11, '2022-05-18 18:36:27.876248', '2022-05-19 09:14:23.501602', 'Role Delete', 7, 'role_delete', NULL, NULL, 1, 1, 0),
(12, '2022-05-18 18:34:55.614617', '2022-05-19 11:32:14.861397', 'Role Assignments', 7, 'user_role', NULL, NULL, 1, 1, 0),
(13, '2022-05-19 09:13:06.535110', '2022-05-19 09:13:56.906714', 'Permission allocation', 7, 'role_access', NULL, NULL, 1, 1, 0),
(68, '2022-05-19 09:13:06.535110', '2022-05-19 09:13:56.906714', 'Admin Area', 1, 'admin_area_m', NULL, NULL, 1, 0, 1);
COMMIT;

-- ----------------------------
-- Table structure for access_log
-- ----------------------------
DROP TABLE IF EXISTS `access_log`;
CREATE TABLE `access_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6) COMMENT 'Update time',
  `user_id` int(11) NOT NULL COMMENT 'User ID',
  `target_url` varchar(255) DEFAULT NULL COMMENT 'Access URL',
  `user_agent` varchar(255) DEFAULT NULL COMMENT 'Visit UA',
  `request_params` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Request parameter get|post',
  `ip` varchar(32) DEFAULT NULL COMMENT 'Access IP',
  `note` varchar(255) DEFAULT NULL COMMENT 'Remark',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='User operation record table';

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6) COMMENT 'Update time',
  `role_name` varchar(25) NOT NULL COMMENT 'Role Name',
  `role_status` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'True: Enable False: Disable',
  `role_desc` varchar(255) DEFAULT NULL COMMENT 'Character description',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Character table';

-- ----------------------------
-- Table structure for role_access
-- ----------------------------
DROP TABLE IF EXISTS `role_access`;
CREATE TABLE `role_access` (
  `role_id` int(11) NOT NULL,
  `access_id` int(11) NOT NULL,
  KEY `role_id` (`role_id`),
  KEY `access_id` (`access_id`),
  CONSTRAINT `role_access_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_access_ibfk_2` FOREIGN KEY (`access_id`) REFERENCES `access` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for system_params
-- ----------------------------
DROP TABLE IF EXISTS `system_params`;
CREATE TABLE `system_params` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6) COMMENT 'Update time',
  `params_name` varchar(255) NOT NULL COMMENT 'parameter name',
  `params` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT 'parameter',
  PRIMARY KEY (`id`),
  UNIQUE KEY `params_name` (`params_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='System parameter table';

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6) COMMENT 'Updated at',
  `username` varchar(25) DEFAULT NULL,
  `user_type` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'True:SuperAdmin False:Admin',
  `password` varchar(255) DEFAULT NULL,
  `nickname` varchar(255) NOT NULL DEFAULT 'dgos',
  `user_phone` varchar(15) DEFAULT NULL COMMENT 'phone number',
  `user_email` varchar(255) DEFAULT NULL COMMENT 'Mail',
  `full_name` varchar(255) DEFAULT NULL COMMENT 'Name',
  `user_status` int(11) NOT NULL DEFAULT 1 COMMENT '0 No activation 1 Normal 2 Disable',
  `header_img` varchar(255) DEFAULT NULL COMMENT 'avatar',
  `sex` int(11) DEFAULT 0 COMMENT '0 Unknown 1 Men and 2 Women',
  `remarks` varchar(30) DEFAULT NULL COMMENT 'Remark',
  `client_host` varchar(19) DEFAULT NULL COMMENT 'Access IP',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='user table';

-- ----------------------------
-- Records of user
-- ----------------------------
BEGIN;
INSERT INTO `user` VALUES (1, '2022-05-18 18:25:56.776176', '2022-07-16 09:36:46.742337', 'root', 1, '$pbkdf2-sha256$29000$f88ZgzDGeC8lJGSM0RpjzA$ZEKDz34TzG0b5Qhd1o1IS6rc63xj1rQV2/T1kohGw/0', 'dgosroot', '19391008993', 'dev@dgos.id', 'Root Administrator', 1, NULL, 0, 'Super Admin', NULL);
COMMIT;

-- ----------------------------
-- Table structure for user_role
-- ----------------------------
DROP TABLE IF EXISTS `user_role`;
CREATE TABLE `user_role` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  KEY `user_id` (`user_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `user_role_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_role_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


DROP TABLE IF EXISTS `device`;
CREATE TABLE `device` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6) COMMENT 'updated at',
  `name` varchar(255) DEFAULT NULL,
  `family` int(11) DEFAULT 0 COMMENT '0 Unknown; 1 Hikvision; and 2 Legrand',
  `building` int(11) DEFAULT 0 COMMENT '1 Gedung DC; and 2 Gedung Pengelola',
  `floor` int(11) DEFAULT 0 COMMENT '',
  `direction` int(11) DEFAULT 0 COMMENT '0 None; 1 In; and 2 Out',
  `ip_address` varchar(255) DEFAULT NULL,
  `username` varchar(20) DEFAULT NULL COMMENT 'username',
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='User Table';

--
-- Dumping data for table `device`
--
BEGIN;
INSERT INTO `device` (`id`, `create_time`, `update_time`, `name`, `family`,  `building`, `floor`, `direction`, `ip_address`, `username`, `password`) VALUES
(1, '2022-12-06 16:31:43.422423', '2022-12-06 16:31:43.422466', 'recorder', 1, 1, 1, 1, '192.168.100.91', 'admin', 'rahasia123'),
(5, '2022-12-06 16:58:31.683149', '2022-12-06 10:19:09.821469', 'absensi', 1, 1, 1, 1, '192.168.100.90', 'admin', 'rahasia123');

COMMIT;

