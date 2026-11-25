-- 学生公寓管理系统数据库初始化脚本

-- ----------------------------
-- 1. 创建数据库
-- ----------------------------
DROP DATABASE IF EXISTS `student_apartment`;
CREATE DATABASE `student_apartment` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE `student_apartment`;

-- ----------------------------
-- 2. 角色表
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` VARCHAR(50) NOT NULL COMMENT '角色名称',
  `role_key` VARCHAR(50) NOT NULL COMMENT '角色标识',
  `description` VARCHAR(255) DEFAULT NULL COMMENT '角色描述',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '状态（0正常 1停用）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_key` (`role_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色表';

-- ----------------------------
-- 3. 用户表
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码',
  `real_name` VARCHAR(50) DEFAULT NULL COMMENT '真实姓名',
  `gender` VARCHAR(10) DEFAULT '男' COMMENT '性别（男/女）',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号码',
  `email` VARCHAR(100) DEFAULT NULL COMMENT '电子邮箱',
  `avatar` VARCHAR(255) DEFAULT NULL COMMENT '头像地址',
  `role_id` BIGINT NOT NULL COMMENT '角色ID',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '状态（0正常 1停用）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_role_id` (`role_id`),
  KEY `idx_phone` (`phone`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户表';

-- ----------------------------
-- 4. 菜单表
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` VARCHAR(50) NOT NULL COMMENT '菜单名称',
  `parent_id` BIGINT DEFAULT 0 COMMENT '父菜单ID',
  `order_num` INT DEFAULT 0 COMMENT '显示顺序',
  `url` VARCHAR(200) DEFAULT '' COMMENT '请求地址',
  `menu_type` CHAR(1) DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `icon` VARCHAR(100) DEFAULT '#' COMMENT '菜单图标',
  `visible` TINYINT DEFAULT 0 COMMENT '是否可见（0可见 1隐藏）',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '状态（0正常 1停用）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单表';

-- ----------------------------
-- 5. 角色菜单关联表
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
  `role_id` BIGINT NOT NULL COMMENT '角色ID',
  `menu_id` BIGINT NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`),
  CONSTRAINT `fk_rm_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`),
  CONSTRAINT `fk_rm_menu` FOREIGN KEY (`menu_id`) REFERENCES `sys_menu` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色菜单关联表';

-- ----------------------------
-- 6. 楼栋表
-- ----------------------------
DROP TABLE IF EXISTS `building`;
CREATE TABLE `building` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '楼栋ID',
  `building_name` VARCHAR(50) NOT NULL COMMENT '楼栋名称',
  `building_code` VARCHAR(20) NOT NULL COMMENT '楼栋编号',
  `floor_count` INT NOT NULL DEFAULT 6 COMMENT '楼层数',
  `gender_limit` TINYINT NOT NULL DEFAULT 0 COMMENT '性别限制（0不限 1男 2女）',
  `description` VARCHAR(500) DEFAULT NULL COMMENT '楼栋描述',
  `image` VARCHAR(255) DEFAULT NULL COMMENT '楼栋图片',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '状态（0正常 1停用）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_building_code` (`building_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='楼栋表';

-- ----------------------------
-- 7. 房间表
-- ----------------------------
DROP TABLE IF EXISTS `room`;
CREATE TABLE `room` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '房间ID',
  `building_id` BIGINT NOT NULL COMMENT '所属楼栋ID',
  `room_number` VARCHAR(20) NOT NULL COMMENT '房间号',
  `room_type` VARCHAR(20) DEFAULT '标准间' COMMENT '房间类型',
  `bed_count` INT NOT NULL DEFAULT 4 COMMENT '床位数',
  `used_count` INT NOT NULL DEFAULT 0 COMMENT '已入住数',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '房间状态（0空闲 1部分入住 2满员 3维修）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_building_id` (`building_id`),
  KEY `idx_room_number` (`room_number`),
  CONSTRAINT `fk_room_building` FOREIGN KEY (`building_id`) REFERENCES `building` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='房间表';

-- ----------------------------
-- 8. 床位表
-- ----------------------------
DROP TABLE IF EXISTS `bed`;
CREATE TABLE `bed` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '床位ID',
  `room_id` BIGINT NOT NULL COMMENT '所属房间ID',
  `bed_number` VARCHAR(10) NOT NULL COMMENT '床位号',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '床位状态（0空闲 1已入住 2维修）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_room_id` (`room_id`),
  CONSTRAINT `fk_bed_room` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='床位表';

-- ----------------------------
-- 9. 入住记录表
-- ----------------------------
DROP TABLE IF EXISTS `check_in`;
CREATE TABLE `check_in` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '入住记录ID',
  `student_id` BIGINT NOT NULL COMMENT '学生用户ID',
  `bed_id` BIGINT NOT NULL COMMENT '床位ID',
  `check_in_time` DATETIME NOT NULL COMMENT '入住时间',
  `check_out_time` DATETIME DEFAULT NULL COMMENT '退宿时间',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '入住状态（0在住 1已退宿）',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_bed_id` (`bed_id`),
  CONSTRAINT `fk_checkin_student` FOREIGN KEY (`student_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `fk_checkin_bed` FOREIGN KEY (`bed_id`) REFERENCES `bed` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='入住记录表';

-- ----------------------------
-- 10. 访客表
-- ----------------------------
DROP TABLE IF EXISTS `visitor`;
CREATE TABLE `visitor` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '访客记录ID',
  `visitor_name` VARCHAR(50) NOT NULL COMMENT '访客姓名',
  `id_card` VARCHAR(20) NOT NULL COMMENT '身份证号',
  `visitor_phone` VARCHAR(20) DEFAULT NULL COMMENT '联系电话',
  `reason` VARCHAR(500) DEFAULT NULL COMMENT '来访事由',
  `student_id` BIGINT NOT NULL COMMENT '被访学生ID',
  `building_id` BIGINT NOT NULL COMMENT '来访楼栋ID',
  `visit_time` DATETIME NOT NULL COMMENT '来访时间',
  `leave_time` DATETIME DEFAULT NULL COMMENT '离开时间',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '访客状态（0来访中 1已离开）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_building_id` (`building_id`),
  KEY `idx_visit_time` (`visit_time`),
  CONSTRAINT `fk_visitor_student` FOREIGN KEY (`student_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `fk_visitor_building` FOREIGN KEY (`building_id`) REFERENCES `building` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='访客表';

-- ----------------------------
-- 11. 报修表
-- ----------------------------
DROP TABLE IF EXISTS `repair`;
CREATE TABLE `repair` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '报修记录ID',
  `student_id` BIGINT NOT NULL COMMENT '报修学生ID',
  `room_id` BIGINT NOT NULL COMMENT '报修房间ID',
  `repair_type` VARCHAR(20) NOT NULL COMMENT '报修类型（水电/家具/网络/门窗/其他）',
  `description` VARCHAR(1000) NOT NULL COMMENT '问题描述',
  `images` VARCHAR(500) DEFAULT NULL COMMENT '图片地址',
  `handler_id` BIGINT DEFAULT NULL COMMENT '处理人ID',
  `handle_result` VARCHAR(500) DEFAULT NULL COMMENT '处理结果',
  `handle_time` DATETIME DEFAULT NULL COMMENT '处理时间',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '报修状态（0待处理 1处理中 2已完成）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_room_id` (`room_id`),
  KEY `idx_handler_id` (`handler_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_repair_student` FOREIGN KEY (`student_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `fk_repair_room` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`),
  CONSTRAINT `fk_repair_handler` FOREIGN KEY (`handler_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='报修表';

-- ----------------------------
-- 12. 公告表
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` VARCHAR(200) NOT NULL COMMENT '公告标题',
  `content` TEXT NOT NULL COMMENT '公告内容',
  `publisher_id` BIGINT NOT NULL COMMENT '发布人ID',
  `publish_scope` VARCHAR(20) NOT NULL DEFAULT '全部' COMMENT '发布范围（全部/管理员/学生）',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '公告状态（0草稿 1已发布）',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_publisher_id` (`publisher_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_notice_publisher` FOREIGN KEY (`publisher_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='公告表';

-- ----------------------------
-- 13. 缴费记录表
-- ----------------------------
DROP TABLE IF EXISTS `fee_record`;
CREATE TABLE `fee_record` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '缴费记录ID',
  `student_id` BIGINT NOT NULL COMMENT '学生用户ID',
  `fee_type` VARCHAR(20) NOT NULL COMMENT '费用类型（住宿费/水费/电费/维修费）',
  `amount` DECIMAL(10, 2) NOT NULL COMMENT '金额',
  `pay_time` DATETIME DEFAULT NULL COMMENT '缴费时间',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '缴费状态（0未缴 1已缴）',
  `description` VARCHAR(500) DEFAULT NULL COMMENT '备注说明',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_fee_type` (`fee_type`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_fee_student` FOREIGN KEY (`student_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='缴费记录表';


-- ============================================================
-- 以下为测试数据
-- ============================================================

-- ----------------------------
-- 角色数据
-- ----------------------------
INSERT INTO `sys_role` (`id`, `role_name`, `role_key`, `description`, `status`, `create_time`) VALUES
(1, '管理员', 'admin', '系统管理员，拥有所有权限', 0, '2024-09-01 10:15:00'),
(2, '宿管员', 'dormAdmin', '宿舍管理员，负责宿舍日常管理', 0, '2024-09-03 14:30:00'),
(3, '学生', 'student', '学生用户，使用基本功能', 0, '2024-09-05 09:45:00');

-- ----------------------------
-- 菜单数据
-- ----------------------------
INSERT INTO `sys_menu` (`id`, `menu_name`, `parent_id`, `order_num`, `url`, `menu_type`, `icon`, `visible`, `status`, `create_time`) VALUES
-- 一级菜单（目录）
(1,   '首页',     0, 1,  '/dashboard/page',  'C', 'fa fa-home',        0, 0, '2024-09-01 10:00:00'),
(2,   '公寓管理', 0, 2,  '',                 'M', 'fa fa-building',    0, 0, '2024-09-01 10:05:00'),
(5,   '入住管理', 0, 3,  '',                 'M', 'fa fa-sign-in',     0, 0, '2024-09-01 10:10:00'),
(6,   '访客管理', 0, 4,  '',                 'M', 'fa fa-users',       0, 0, '2024-09-01 10:15:00'),
(7,   '报修管理', 0, 5,  '',                 'M', 'fa fa-wrench',      0, 0, '2024-09-01 10:20:00'),
(8,   '公告管理', 0, 6,  '',                 'M', 'fa fa-bullhorn',    0, 0, '2024-09-01 10:25:00'),
(9,   '缴费管理', 0, 7,  '',                 'M', 'fa fa-money',       0, 0, '2024-09-01 10:30:00'),
(10,  '系统管理', 0, 8,  '',                 'M', 'fa fa-cog',         0, 0, '2024-09-01 10:35:00'),
(11,  '个人中心', 0, 9,  '/profile/page',    'C', 'fa fa-user',        0, 0, '2024-09-01 10:40:00'),

-- 公寓管理子菜单（楼栋、房间、床位归在一起）
(201, '楼栋管理', 2, 1,  '/building/page',   'C', 'fa fa-building',  0, 0, '2024-09-02 09:00:00'),
(202, '楼栋新增', 2, 2,  '',                 'F', '#', 0, 0, '2024-09-02 09:05:00'),
(203, '楼栋修改', 2, 3,  '',                 'F', '#', 0, 0, '2024-09-02 09:10:00'),
(204, '楼栋删除', 2, 4,  '',                 'F', '#', 0, 0, '2024-09-02 09:15:00'),
(301, '房间管理', 2, 5,  '/room/page',       'C', 'fa fa-bed',       0, 0, '2024-09-02 10:00:00'),
(302, '房间新增', 2, 6,  '',                 'F', '#', 0, 0, '2024-09-02 10:05:00'),
(303, '房间修改', 2, 7,  '',                 'F', '#', 0, 0, '2024-09-02 10:10:00'),
(304, '房间删除', 2, 8,  '',                 'F', '#', 0, 0, '2024-09-02 10:15:00'),
(401, '床位管理', 2, 9,  '/bed/page',        'C', 'fa fa-th-large',  0, 0, '2024-09-02 11:00:00'),
(402, '床位新增', 2, 10, '',                 'F', '#', 0, 0, '2024-09-02 11:05:00'),
(403, '床位修改', 2, 11, '',                 'F', '#', 0, 0, '2024-09-02 11:10:00'),
(404, '床位删除', 2, 12, '',                 'F', '#', 0, 0, '2024-09-02 11:15:00'),

-- 入住管理子菜单
(501, '入住列表', 5, 1,  '/checkin/page',    'C', '#', 0, 0, '2024-09-03 09:00:00'),
(502, '办理入住', 5, 2,  '',                 'F', '#', 0, 0, '2024-09-03 09:05:00'),
(503, '修改入住', 5, 3,  '',                 'F', '#', 0, 0, '2024-09-03 09:10:00'),
(504, '办理退宿', 5, 4,  '',                 'F', '#', 0, 0, '2024-09-03 09:15:00'),

-- 访客管理子菜单
(601, '访客列表', 6, 1,  '/visitor/page',    'C', '#', 0, 0, '2024-09-04 09:00:00'),
(602, '访客登记', 6, 2,  '',                 'F', '#', 0, 0, '2024-09-04 09:05:00'),
(603, '访客修改', 6, 3,  '',                 'F', '#', 0, 0, '2024-09-04 09:10:00'),
(604, '访客删除', 6, 4,  '',                 'F', '#', 0, 0, '2024-09-04 09:15:00'),

-- 报修管理子菜单
(701, '报修列表', 7, 1,  '/repair/page',     'C', '#', 0, 0, '2024-09-05 09:00:00'),
(702, '提交报修', 7, 2,  '',                 'F', '#', 0, 0, '2024-09-05 09:05:00'),
(703, '处理报修', 7, 3,  '',                 'F', '#', 0, 0, '2024-09-05 09:10:00'),
(704, '报修删除', 7, 4,  '',                 'F', '#', 0, 0, '2024-09-05 09:15:00'),

-- 公告管理子菜单
(801, '公告列表', 8, 1,  '/notice/page',     'C', '#', 0, 0, '2024-09-06 09:00:00'),
(802, '公告新增', 8, 2,  '',                 'F', '#', 0, 0, '2024-09-06 09:05:00'),
(803, '公告修改', 8, 3,  '',                 'F', '#', 0, 0, '2024-09-06 09:10:00'),
(804, '公告删除', 8, 4,  '',                 'F', '#', 0, 0, '2024-09-06 09:15:00'),

-- 缴费管理子菜单
(901, '缴费列表', 9, 1,  '/fee/page',        'C', '#', 0, 0, '2024-09-07 09:00:00'),
(902, '缴费新增', 9, 2,  '',                 'F', '#', 0, 0, '2024-09-07 09:05:00'),
(903, '缴费修改', 9, 3,  '',                 'F', '#', 0, 0, '2024-09-07 09:10:00'),
(904, '缴费删除', 9, 4,  '',                 'F', '#', 0, 0, '2024-09-07 09:15:00'),

-- 系统管理子菜单
(1001, '用户管理', 10, 1, '/user/page',       'C', 'fa fa-user',   0, 0, '2024-09-08 09:00:00'),
(1002, '角色管理', 10, 2, '/role/page',       'C', 'fa fa-shield',  0, 0, '2024-09-08 10:00:00'),
(1003, '菜单管理', 10, 3, '/menu/page',       'C', 'fa fa-bars',    0, 0, '2024-09-08 11:00:00'),

-- 用户管理按钮
(1011, '用户查询', 1001, 1, '#', 'F', '#', 0, 0, '2024-09-08 09:10:00'),
(1012, '用户新增', 1001, 2, '#', 'F', '#', 0, 0, '2024-09-08 09:15:00'),
(1013, '用户修改', 1001, 3, '#', 'F', '#', 0, 0, '2024-09-08 09:20:00'),
(1014, '用户删除', 1001, 4, '#', 'F', '#', 0, 0, '2024-09-08 09:25:00'),

-- 角色管理按钮
(1021, '角色查询', 1002, 1, '#', 'F', '#', 0, 0, '2024-09-08 10:10:00'),
(1022, '角色新增', 1002, 2, '#', 'F', '#', 0, 0, '2024-09-08 10:15:00'),
(1023, '角色修改', 1002, 3, '#', 'F', '#', 0, 0, '2024-09-08 10:20:00'),
(1024, '角色删除', 1002, 4, '#', 'F', '#', 0, 0, '2024-09-08 10:25:00'),

-- 菜单管理按钮
(1031, '菜单查询', 1003, 1, '#', 'F', '#', 0, 0, '2024-09-08 11:10:00'),
(1032, '菜单新增', 1003, 2, '#', 'F', '#', 0, 0, '2024-09-08 11:15:00'),
(1033, '菜单修改', 1003, 3, '#', 'F', '#', 0, 0, '2024-09-08 11:20:00'),
(1034, '菜单删除', 1003, 4, '#', 'F', '#', 0, 0, '2024-09-08 11:25:00');


-- ----------------------------
-- 角色菜单关联数据
-- ----------------------------

-- 管理员（admin）拥有所有菜单权限
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES
(1, 1), (1, 2), (1, 5), (1, 6), (1, 7), (1, 8), (1, 9), (1, 10), (1, 11),
(1, 201), (1, 202), (1, 203), (1, 204),
(1, 301), (1, 302), (1, 303), (1, 304),
(1, 401), (1, 402), (1, 403), (1, 404),
(1, 501), (1, 502), (1, 503), (1, 504),
(1, 601), (1, 602), (1, 603), (1, 604),
(1, 701), (1, 702), (1, 703), (1, 704),
(1, 801), (1, 802), (1, 803), (1, 804),
(1, 901), (1, 902), (1, 903), (1, 904),
(1, 1001), (1, 1002), (1, 1003);

-- 宿管员（dormAdmin）拥有业务管理菜单，不含系统管理
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES
(2, 1), (2, 2), (2, 5), (2, 6), (2, 7), (2, 8), (2, 9), (2, 11),
(2, 201), (2, 202), (2, 203), (2, 204),
(2, 301), (2, 302), (2, 303), (2, 304),
(2, 401), (2, 402), (2, 403), (2, 404),
(2, 501), (2, 502), (2, 503), (2, 504),
(2, 601), (2, 602), (2, 603), (2, 604),
(2, 701), (2, 702), (2, 703), (2, 704),
(2, 801), (2, 802), (2, 803), (2, 804),
(2, 901), (2, 902), (2, 903), (2, 904);

-- 学生（student）拥有有限菜单权限
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES
(3, 1), (3, 11),
(3, 5), (3, 501),
(3, 7), (3, 701), (3, 702),
(3, 8), (3, 801),
(3, 9), (3, 901);


-- ----------------------------
-- 用户数据（密码均为123456的MD5值）
-- ----------------------------
INSERT INTO `sys_user` (`id`, `username`, `password`, `real_name`, `gender`, `phone`, `email`, `avatar`, `role_id`, `status`, `create_time`) VALUES
-- 管理员
(1,  'admin',     'e10adc3949ba59abbe56e057f20f883e', '超级管理员', '男', '13800000001', 'admin@apartment.com',     NULL, 1, 0, '2025-01-01 10:00:00'),
(2,  'zhangwei',  'e10adc3949ba59abbe56e057f20f883e', '张伟',       '男', '13800000002', 'zhangwei@apartment.com',  NULL, 1, 0, '2025-01-15 14:30:00'),
(3,  'lina',      'e10adc3949ba59abbe56e057f20f883e', '李娜',       '女', '13800000003', 'lina@apartment.com',      NULL, 1, 0, '2025-02-01 09:15:00'),

-- 宿管员
(4,  'wangfang',  'e10adc3949ba59abbe56e057f20f883e', '王芳',       '女', '13800000004', 'wangfang@apartment.com',  NULL, 2, 0, '2025-01-05 08:30:00'),
(5,  'liuyang',   'e10adc3949ba59abbe56e057f20f883e', '刘洋',       '男', '13800000005', 'liuyang@apartment.com',   NULL, 2, 0, '2025-01-20 11:00:00'),
(6,  'chenxia',   'e10adc3949ba59abbe56e057f20f883e', '陈霞',       '女', '13800000006', 'chenxia@apartment.com',   NULL, 2, 0, '2025-02-10 16:45:00'),

-- 学生
(7,  'stu_001',   'e10adc3949ba59abbe56e057f20f883e', '赵明',       '男', '15900000001', 'zhaoming@stu.edu.cn',     NULL, 3, 0, '2025-02-20 10:00:00'),
(8,  'stu_002',   'e10adc3949ba59abbe56e057f20f883e', '钱丽',       '女', '15900000002', 'qianli@stu.edu.cn',       NULL, 3, 0, '2025-02-20 10:05:00'),
(9,  'stu_003',   'e10adc3949ba59abbe56e057f20f883e', '孙强',       '男', '15900000003', 'sunqiang@stu.edu.cn',     NULL, 3, 0, '2025-02-21 09:30:00'),
(10, 'stu_004',   'e10adc3949ba59abbe56e057f20f883e', '李婷',       '女', '15900000004', 'liting@stu.edu.cn',       NULL, 3, 0, '2025-02-22 14:00:00'),
(11, 'stu_005',   'e10adc3949ba59abbe56e057f20f883e', '周杰',       '男', '15900000005', 'zhoujie@stu.edu.cn',      NULL, 3, 0, '2025-02-25 08:20:00'),
(12, 'stu_006',   'e10adc3949ba59abbe56e057f20f883e', '吴敏',       '女', '15900000006', 'wumin@stu.edu.cn',        NULL, 3, 0, '2025-03-01 10:10:00'),
(13, 'stu_007',   'e10adc3949ba59abbe56e057f20f883e', '郑浩',       '男', '15900000007', 'zhenghao@stu.edu.cn',     NULL, 3, 0, '2025-03-01 10:15:00'),
(14, 'stu_008',   'e10adc3949ba59abbe56e057f20f883e', '王雪',       '女', '15900000008', 'wangxue@stu.edu.cn',      NULL, 3, 0, '2025-03-05 09:00:00'),
(15, 'stu_009',   'e10adc3949ba59abbe56e057f20f883e', '冯涛',       '男', '15900000009', 'fengtao@stu.edu.cn',      NULL, 3, 0, '2025-03-10 11:30:00'),
(16, 'stu_010',   'e10adc3949ba59abbe56e057f20f883e', '陈雨',       '女', '15900000010', 'chenyu@stu.edu.cn',       NULL, 3, 0, '2025-03-15 13:40:00'),
(17, 'stu_011',   'e10adc3949ba59abbe56e057f20f883e', '韩磊',       '男', '15900000011', 'hanlei@stu.edu.cn',       NULL, 3, 0, '2025-04-01 08:00:00'),
(18, 'stu_012',   'e10adc3949ba59abbe56e057f20f883e', '杨柳',       '女', '15900000012', 'yangliu@stu.edu.cn',      NULL, 3, 0, '2025-04-10 15:00:00'),
(19, 'stu_013',   'e10adc3949ba59abbe56e057f20f883e', '徐鹏',       '男', '15900000013', 'xupeng@stu.edu.cn',       NULL, 3, 0, '2025-05-01 09:20:00'),
(20, 'stu_014',   'e10adc3949ba59abbe56e057f20f883e', '何静',       '女', '15900000014', 'hejing@stu.edu.cn',       NULL, 3, 0, '2025-06-01 10:50:00'),
(21, 'stu_015',   'e10adc3949ba59abbe56e057f20f883e', '马超',       '男', '15900000015', 'machao@stu.edu.cn',       NULL, 3, 0, '2025-07-01 14:30:00'),
(22, 'stu_016',   'e10adc3949ba59abbe56e057f20f883e', '林莹',       '女', '15900000016', 'linying@stu.edu.cn',      NULL, 3, 0, '2025-08-15 09:10:00');


-- ----------------------------
-- 楼栋数据
-- ----------------------------
INSERT INTO `building` (`id`, `building_name`, `building_code`, `floor_count`, `gender_limit`, `description`, `image`, `status`, `create_time`) VALUES
(1, '梅园1号楼', 'MY-01', 6, 1, '男生宿舍，共6层，每层20间房', NULL, 0, '2025-01-02 08:00:00'),
(2, '梅园2号楼', 'MY-02', 6, 1, '男生宿舍，共6层，每层20间房', NULL, 0, '2025-01-02 08:30:00'),
(3, '兰园1号楼', 'LY-01', 7, 2, '女生宿舍，共7层，每层18间房', NULL, 0, '2025-01-03 09:00:00'),
(4, '兰园2号楼', 'LY-02', 7, 2, '女生宿舍，共7层，每层18间房', NULL, 0, '2025-01-03 09:30:00'),
(5, '竹园1号楼', 'ZY-01', 8, 0, '混合宿舍，共8层，1-4层男生，5-8层女生', NULL, 0, '2025-01-05 10:00:00'),
(6, '菊园1号楼', 'JY-01', 5, 1, '男生宿舍，共5层，研究生楼', NULL, 0, '2025-02-15 14:00:00');


-- ----------------------------
-- 房间数据（30+ 间）
-- ----------------------------
INSERT INTO `room` (`id`, `building_id`, `room_number`, `room_type`, `bed_count`, `used_count`, `status`, `create_time`) VALUES
-- 梅园1号楼
(1,  1, '101', '四人间', 4, 4, 2, '2025-01-10 10:00:00'),
(2,  1, '102', '四人间', 4, 3, 1, '2025-01-10 10:05:00'),
(3,  1, '103', '四人间', 4, 2, 1, '2025-01-10 10:10:00'),
(4,  1, '201', '四人间', 4, 0, 0, '2025-01-10 10:15:00'),
(5,  1, '202', '四人间', 4, 0, 3, '2025-02-01 08:00:00'),
(6,  1, '301', '六人间', 6, 2, 1, '2025-02-01 08:05:00'),
-- 梅园2号楼
(7,  2, '101', '四人间', 4, 4, 2, '2025-01-12 09:00:00'),
(8,  2, '102', '四人间', 4, 1, 1, '2025-01-12 09:05:00'),
(9,  2, '103', '二人间', 2, 0, 0, '2025-01-12 09:10:00'),
(10, 2, '201', '四人间', 4, 2, 1, '2025-01-15 14:00:00'),
(11, 2, '202', '四人间', 4, 0, 0, '2025-01-15 14:05:00'),
-- 兰园1号楼
(12, 3, '101', '四人间', 4, 4, 2, '2025-01-18 10:00:00'),
(13, 3, '102', '四人间', 4, 2, 1, '2025-01-18 10:05:00'),
(14, 3, '103', '四人间', 4, 0, 0, '2025-01-18 10:10:00'),
(15, 3, '201', '六人间', 6, 3, 1, '2025-02-05 09:00:00'),
(16, 3, '202', '四人间', 4, 0, 0, '2025-02-05 09:05:00'),
(17, 3, '301', '四人间', 4, 1, 1, '2025-02-10 11:00:00'),
-- 兰园2号楼
(18, 4, '101', '四人间', 4, 3, 1, '2025-01-20 08:30:00'),
(19, 4, '102', '四人间', 4, 0, 0, '2025-01-20 08:35:00'),
(20, 4, '201', '二人间', 2, 2, 2, '2025-02-08 10:00:00'),
(21, 4, '202', '四人间', 4, 0, 0, '2025-02-08 10:05:00'),
-- 竹园1号楼
(22, 5, '101', '四人间', 4, 2, 1, '2025-01-25 09:00:00'),
(23, 5, '102', '四人间', 4, 0, 0, '2025-01-25 09:05:00'),
(24, 5, '201', '四人间', 4, 1, 1, '2025-02-15 13:00:00'),
(25, 5, '301', '六人间', 6, 0, 0, '2025-02-15 13:05:00'),
(26, 5, '501', '四人间', 4, 2, 1, '2025-03-01 10:00:00'),
(27, 5, '502', '四人间', 4, 0, 0, '2025-03-01 10:05:00'),
-- 菊园1号楼
(28, 6, '101', '二人间', 2, 1, 1, '2025-03-01 11:00:00'),
(29, 6, '102', '二人间', 2, 0, 0, '2025-03-01 11:05:00'),
(30, 6, '201', '二人间', 2, 2, 2, '2025-03-05 14:00:00'),
(31, 6, '202', '四人间', 4, 0, 3, '2025-03-05 14:05:00'),
(32, 6, '301', '四人间', 4, 0, 0, '2025-03-10 09:00:00');


-- ----------------------------
-- 床位数据（60+ 张）
-- ----------------------------
INSERT INTO `bed` (`id`, `room_id`, `bed_number`, `status`, `create_time`) VALUES
-- 房间1（梅1-101，4人间，满员）
(1,  1, '1-1', 1, '2025-01-10 10:30:00'),
(2,  1, '1-2', 1, '2025-01-10 10:30:00'),
(3,  1, '1-3', 1, '2025-01-10 10:30:00'),
(4,  1, '1-4', 1, '2025-01-10 10:30:00'),
-- 房间2（梅1-102，4人间，3人入住）
(5,  2, '2-1', 1, '2025-01-10 10:35:00'),
(6,  2, '2-2', 1, '2025-01-10 10:35:00'),
(7,  2, '2-3', 1, '2025-01-10 10:35:00'),
(8,  2, '2-4', 0, '2025-01-10 10:35:00'),
-- 房间3（梅1-103，4人间，2人入住）
(9,  3, '3-1', 1, '2025-01-10 10:40:00'),
(10, 3, '3-2', 1, '2025-01-10 10:40:00'),
(11, 3, '3-3', 0, '2025-01-10 10:40:00'),
(12, 3, '3-4', 0, '2025-01-10 10:40:00'),
-- 房间4（梅1-201，4人间，空闲）
(13, 4, '4-1', 0, '2025-01-10 10:45:00'),
(14, 4, '4-2', 0, '2025-01-10 10:45:00'),
(15, 4, '4-3', 0, '2025-01-10 10:45:00'),
(16, 4, '4-4', 0, '2025-01-10 10:45:00'),
-- 房间6（梅1-301，6人间，2人入住）
(17, 6, '6-1', 1, '2025-02-01 08:30:00'),
(18, 6, '6-2', 1, '2025-02-01 08:30:00'),
(19, 6, '6-3', 0, '2025-02-01 08:30:00'),
(20, 6, '6-4', 0, '2025-02-01 08:30:00'),
(21, 6, '6-5', 0, '2025-02-01 08:30:00'),
(22, 6, '6-6', 0, '2025-02-01 08:30:00'),
-- 房间7（梅2-101，4人间，满员）
(23, 7, '7-1', 1, '2025-01-12 09:30:00'),
(24, 7, '7-2', 1, '2025-01-12 09:30:00'),
(25, 7, '7-3', 1, '2025-01-12 09:30:00'),
(26, 7, '7-4', 1, '2025-01-12 09:30:00'),
-- 房间8（梅2-102，4人间，1人入住）
(27, 8, '8-1', 1, '2025-01-12 09:35:00'),
(28, 8, '8-2', 0, '2025-01-12 09:35:00'),
(29, 8, '8-3', 0, '2025-01-12 09:35:00'),
(30, 8, '8-4', 0, '2025-01-12 09:35:00'),
-- 房间10（梅2-201，4人间，2人入住）
(31, 10, '10-1', 1, '2025-01-15 14:30:00'),
(32, 10, '10-2', 1, '2025-01-15 14:30:00'),
(33, 10, '10-3', 0, '2025-01-15 14:30:00'),
(34, 10, '10-4', 0, '2025-01-15 14:30:00'),
-- 房间12（兰1-101，4人间，满员）
(35, 12, '12-1', 1, '2025-01-18 10:30:00'),
(36, 12, '12-2', 1, '2025-01-18 10:30:00'),
(37, 12, '12-3', 1, '2025-01-18 10:30:00'),
(38, 12, '12-4', 1, '2025-01-18 10:30:00'),
-- 房间13（兰1-102，4人间，2人入住）
(39, 13, '13-1', 1, '2025-01-18 10:35:00'),
(40, 13, '13-2', 1, '2025-01-18 10:35:00'),
(41, 13, '13-3', 0, '2025-01-18 10:35:00'),
(42, 13, '13-4', 0, '2025-01-18 10:35:00'),
-- 房间15（兰1-201，6人间，3人入住）
(43, 15, '15-1', 1, '2025-02-05 09:30:00'),
(44, 15, '15-2', 1, '2025-02-05 09:30:00'),
(45, 15, '15-3', 1, '2025-02-05 09:30:00'),
(46, 15, '15-4', 0, '2025-02-05 09:30:00'),
(47, 15, '15-5', 0, '2025-02-05 09:30:00'),
(48, 15, '15-6', 0, '2025-02-05 09:30:00'),
-- 房间17（兰1-301，4人间，1人入住）
(49, 17, '17-1', 1, '2025-02-10 11:30:00'),
(50, 17, '17-2', 0, '2025-02-10 11:30:00'),
(51, 17, '17-3', 0, '2025-02-10 11:30:00'),
(52, 17, '17-4', 0, '2025-02-10 11:30:00'),
-- 房间18（兰2-101，4人间，3人入住）
(53, 18, '18-1', 1, '2025-01-20 09:00:00'),
(54, 18, '18-2', 1, '2025-01-20 09:00:00'),
(55, 18, '18-3', 1, '2025-01-20 09:00:00'),
(56, 18, '18-4', 0, '2025-01-20 09:00:00'),
-- 房间20（兰2-201，2人间，满员）
(57, 20, '20-1', 1, '2025-02-08 10:30:00'),
(58, 20, '20-2', 1, '2025-02-08 10:30:00'),
-- 房间22（竹1-101，4人间，2人入住）
(59, 22, '22-1', 1, '2025-01-25 09:30:00'),
(60, 22, '22-2', 1, '2025-01-25 09:30:00'),
(61, 22, '22-3', 0, '2025-01-25 09:30:00'),
(62, 22, '22-4', 0, '2025-01-25 09:30:00'),
-- 房间24（竹1-201，4人间，1人入住）
(63, 24, '24-1', 1, '2025-02-15 13:30:00'),
(64, 24, '24-2', 0, '2025-02-15 13:30:00'),
(65, 24, '24-3', 0, '2025-02-15 13:30:00'),
(66, 24, '24-4', 0, '2025-02-15 13:30:00'),
-- 房间26（竹1-501，4人间，2人入住）
(67, 26, '26-1', 1, '2025-03-01 10:30:00'),
(68, 26, '26-2', 1, '2025-03-01 10:30:00'),
(69, 26, '26-3', 0, '2025-03-01 10:30:00'),
(70, 26, '26-4', 0, '2025-03-01 10:30:00'),
-- 房间28（菊1-101，2人间，1人入住）
(71, 28, '28-1', 1, '2025-03-01 11:30:00'),
(72, 28, '28-2', 0, '2025-03-01 11:30:00'),
-- 房间30（菊1-201，2人间，满员）
(73, 30, '30-1', 1, '2025-03-05 14:30:00'),
(74, 30, '30-2', 1, '2025-03-05 14:30:00');


-- ----------------------------
-- 入住记录数据（20+ 条）
-- ----------------------------
INSERT INTO `check_in` (`id`, `student_id`, `bed_id`, `check_in_time`, `check_out_time`, `status`, `remark`, `create_time`) VALUES
(1,  7,  1,  '2025-02-25 14:00:00', NULL,                    0, '正常入住', '2025-02-25 14:00:00'),
(2,  9,  2,  '2025-02-25 14:30:00', NULL,                    0, '正常入住', '2025-02-25 14:30:00'),
(3,  11, 3,  '2025-02-25 15:00:00', NULL,                    0, NULL,       '2025-02-25 15:00:00'),
(4,  13, 4,  '2025-02-26 09:00:00', NULL,                    0, NULL,       '2025-02-26 09:00:00'),
(5,  15, 5,  '2025-02-26 10:00:00', NULL,                    0, '正常入住', '2025-02-26 10:00:00'),
(6,  17, 6,  '2025-02-27 08:30:00', NULL,                    0, NULL,       '2025-02-27 08:30:00'),
(7,  19, 7,  '2025-02-27 09:00:00', NULL,                    0, NULL,       '2025-02-27 09:00:00'),
(8,  21, 9,  '2025-02-28 10:00:00', NULL,                    0, '正常入住', '2025-02-28 10:00:00'),
(9,  7,  10, '2025-01-15 10:00:00', '2025-02-20 16:00:00',   1, '调换宿舍', '2025-01-15 10:00:00'),
(10, 8,  35, '2025-03-01 09:00:00', NULL,                    0, '正常入住', '2025-03-01 09:00:00'),
(11, 10, 36, '2025-03-01 09:30:00', NULL,                    0, NULL,       '2025-03-01 09:30:00'),
(12, 12, 37, '2025-03-02 08:00:00', NULL,                    0, NULL,       '2025-03-02 08:00:00'),
(13, 14, 38, '2025-03-02 08:30:00', NULL,                    0, '正常入住', '2025-03-02 08:30:00'),
(14, 16, 39, '2025-03-05 10:00:00', NULL,                    0, NULL,       '2025-03-05 10:00:00'),
(15, 18, 40, '2025-03-05 10:30:00', NULL,                    0, NULL,       '2025-03-05 10:30:00'),
(16, 20, 43, '2025-03-08 14:00:00', NULL,                    0, '正常入住', '2025-03-08 14:00:00'),
(17, 22, 44, '2025-03-08 14:30:00', NULL,                    0, NULL,       '2025-03-08 14:30:00'),
(18, 8,  45, '2025-01-20 09:00:00', '2025-02-28 16:00:00',   1, '学期结束退宿', '2025-01-20 09:00:00'),
(19, 10, 49, '2025-03-10 08:00:00', NULL,                    0, NULL,       '2025-03-10 08:00:00'),
(20, 12, 53, '2025-03-12 09:00:00', NULL,                    0, NULL,       '2025-03-12 09:00:00'),
(21, 14, 54, '2025-03-12 09:30:00', NULL,                    0, '正常入住', '2025-03-12 09:30:00'),
(22, 16, 55, '2025-03-15 10:00:00', NULL,                    0, NULL,       '2025-03-15 10:00:00'),
(23, 18, 57, '2025-03-18 08:00:00', NULL,                    0, NULL,       '2025-03-18 08:00:00'),
(24, 20, 58, '2025-03-18 08:30:00', NULL,                    0, '正常入住', '2025-03-18 08:30:00');


-- ----------------------------
-- 访客记录数据（15+ 条）
-- ----------------------------
INSERT INTO `visitor` (`id`, `visitor_name`, `id_card`, `visitor_phone`, `reason`, `student_id`, `building_id`, `visit_time`, `leave_time`, `status`, `create_time`) VALUES
(1,  '赵父',   '320102198001011234', '13700001001', '探望孩子',           7,  1, '2025-03-05 10:00:00', '2025-03-05 17:30:00', 1, '2025-03-05 10:00:00'),
(2,  '钱母',   '320102198205062345', '13700001002', '送生活用品',         8,  3, '2025-03-08 09:30:00', '2025-03-08 12:00:00', 1, '2025-03-08 09:30:00'),
(3,  '孙同学', '320102200301073456', '15800001001', '找同学讨论课题',     9,  1, '2025-03-10 14:00:00', '2025-03-10 18:00:00', 1, '2025-03-10 14:00:00'),
(4,  '李姐',   '320102199508084567', '13700001003', '探望妹妹',           10, 3, '2025-03-12 11:00:00', '2025-03-12 15:30:00', 1, '2025-03-12 11:00:00'),
(5,  '周叔',   '320102197603095678', '13700001004', '接孩子回家',         11, 1, '2025-03-15 08:00:00', '2025-03-15 09:30:00', 1, '2025-03-15 08:00:00'),
(6,  '吴同学', '320102200204106789', '15800001002', '归还借书',           12, 3, '2025-03-18 16:00:00', '2025-03-18 17:00:00', 1, '2025-03-18 16:00:00'),
(7,  '郑父',   '320102197805117890', '13700001005', '送冬衣',             13, 1, '2025-04-01 09:00:00', '2025-04-01 11:30:00', 1, '2025-04-01 09:00:00'),
(8,  '王母',   '320102198006128901', '13700001006', '探望女儿',           14, 3, '2025-04-10 10:00:00', '2025-04-10 16:00:00', 1, '2025-04-10 10:00:00'),
(9,  '冯同学', '320102200307139012', '15800001003', '讨论项目',           15, 2, '2025-05-05 14:00:00', '2025-05-05 19:00:00', 1, '2025-05-05 14:00:00'),
(10, '陈阿姨', '320102197908140123', '13700001007', '送药品',             16, 4, '2025-06-10 09:30:00', '2025-06-10 10:30:00', 1, '2025-06-10 09:30:00'),
(11, '韩父',   '320102197509151234', '13700001008', '家长会',             17, 6, '2025-08-20 08:30:00', '2025-08-20 12:00:00', 1, '2025-08-20 08:30:00'),
(12, '杨同学', '320102200210162345', '15800001004', '串门',               18, 3, '2025-09-15 15:00:00', '2025-09-15 18:00:00', 1, '2025-09-15 15:00:00'),
(13, '徐父母', '320102197611173456', '13700001009', '看望孩子',           19, 5, '2025-11-01 10:00:00', '2025-11-01 17:00:00', 1, '2025-11-01 10:00:00'),
(14, '何同学', '320102200312184567', '15800001005', '借东西',             20, 4, '2026-01-10 14:00:00', '2026-01-10 16:00:00', 1, '2026-01-10 14:00:00'),
(15, '马父',   '320102197213195678', '13700001010', '帮搬家',             21, 5, '2026-02-20 08:00:00', NULL,                  0, '2026-02-20 08:00:00'),
(16, '林母',   '320102198014206789', '13700001011', '送开学用品',         22, 5, '2026-03-01 09:00:00', '2026-03-01 12:00:00', 1, '2026-03-01 09:00:00');


-- ----------------------------
-- 报修记录数据（20+ 条）
-- ----------------------------
INSERT INTO `repair` (`id`, `student_id`, `room_id`, `repair_type`, `description`, `images`, `handler_id`, `handle_result`, `handle_time`, `status`, `create_time`) VALUES
(1,  7,  1,  '水电',   '卫生间水龙头漏水，滴水不止',                  NULL, 4,    '已更换新水龙头',           '2025-03-08 15:00:00', 2, '2025-03-06 08:30:00'),
(2,  9,  1,  '网络',   '宿舍WiFi信号很差，经常断连',                  NULL, 5,    '已更换路由器并调整位置',   '2025-03-12 10:00:00', 2, '2025-03-10 09:00:00'),
(3,  11, 1,  '家具',   '上铺床板有裂缝，有安全隐患',                  NULL, 4,    '已更换新床板',             '2025-03-15 14:30:00', 2, '2025-03-13 07:45:00'),
(4,  8,  12, '门窗',   '窗户关不严，冬天漏风',                        NULL, 6,    '已修复窗户密封条',         '2025-03-20 11:00:00', 2, '2025-03-18 16:20:00'),
(5,  10, 12, '水电',   '阳台灯不亮',                                  NULL, 4,    '已更换灯泡',               '2025-04-02 09:00:00', 2, '2025-03-30 14:00:00'),
(6,  13, 2,  '其他',   '墙壁有大面积霉斑，影响健康',                  NULL, 5,    '已重新粉刷墙壁',           '2025-04-15 16:00:00', 2, '2025-04-10 08:00:00'),
(7,  15, 2,  '水电',   '热水器不出热水',                              NULL, 6,    NULL,                       NULL,                  1, '2025-05-01 10:30:00'),
(8,  17, 6,  '家具',   '衣柜门掉了一个合页',                          NULL, 4,    '已修复合页',               '2025-05-20 14:00:00', 2, '2025-05-15 09:20:00'),
(9,  19, 7,  '网络',   '网线接口松动，无法上网',                      NULL, NULL, NULL,                       NULL,                  0, '2025-06-01 11:00:00'),
(10, 21, 3,  '门窗',   '门锁损坏，无法正常锁门',                      NULL, 5,    '已更换新门锁',             '2025-06-18 10:00:00', 2, '2025-06-15 20:00:00'),
(11, 12, 12, '水电',   '卫生间排水管堵塞',                            NULL, 6,    '已疏通排水管',             '2025-07-05 15:00:00', 2, '2025-07-01 07:30:00'),
(12, 14, 13, '其他',   '天花板有渗水痕迹',                            NULL, 4,    NULL,                       NULL,                  1, '2025-08-10 13:00:00'),
(13, 16, 13, '家具',   '书桌抽屉拉不开',                              NULL, 5,    '已修复抽屉滑轨',           '2025-09-05 09:00:00', 2, '2025-09-01 16:40:00'),
(14, 18, 15, '水电',   '房间电路跳闸',                                NULL, NULL, NULL,                       NULL,                  0, '2025-10-10 22:00:00'),
(15, 20, 15, '网络',   '网速太慢，无法正常使用',                      NULL, 6,    '已升级网络带宽',           '2025-11-12 11:00:00', 2, '2025-11-08 10:15:00'),
(16, 22, 18, '门窗',   '阳台推拉门滑轨损坏',                          NULL, 4,    NULL,                       NULL,                  1, '2025-12-01 08:45:00'),
(17, 7,  1,  '其他',   '空调遥控器丢失，需要配一个新的',              NULL, 5,    '已配置新遥控器',           '2026-01-10 14:00:00', 2, '2026-01-05 09:30:00'),
(18, 9,  1,  '水电',   '马桶冲水按钮失灵',                            NULL, NULL, NULL,                       NULL,                  0, '2026-01-20 07:00:00'),
(19, 11, 1,  '家具',   '椅子腿断了一根',                              NULL, 6,    '已更换新椅子',             '2026-02-15 10:00:00', 2, '2026-02-10 15:30:00'),
(20, 8,  12, '网络',   '网络端口损坏',                                NULL, NULL, NULL,                       NULL,                  0, '2026-02-28 18:00:00'),
(21, 10, 12, '水电',   '洗手池下水管接头漏水',                        NULL, 4,    NULL,                       NULL,                  1, '2026-03-05 09:00:00'),
(22, 13, 2,  '门窗',   '纱窗破了一个大洞',                            NULL, NULL, NULL,                       NULL,                  0, '2026-03-12 14:20:00');


-- ----------------------------
-- 公告数据（10+ 条）
-- ----------------------------
INSERT INTO `notice` (`id`, `title`, `content`, `publisher_id`, `publish_scope`, `status`, `create_time`) VALUES
(1,  '关于2025年春季学期宿舍安全检查的通知',
     '各位同学：\n\n为确保宿舍安全，学校将于2025年3月15日至3月20日对所有宿舍进行安全大检查。检查内容包括：用电安全、消防设施、违禁物品等。请各位同学提前做好准备，保持宿舍整洁。\n\n学生公寓管理中心\n2025年3月10日',
     1, '全部', 1, '2025-03-10 09:00:00'),
(2,  '宿舍热水系统维护通知',
     '各位同学：\n\n因热水系统设备需要维护升级，2025年4月5日（周六）8:00-18:00将暂停热水供应。请同学们提前做好准备，给您带来的不便敬请谅解。\n\n后勤服务中心\n2025年4月1日',
     4, '学生', 1, '2025-04-01 14:00:00'),
(3,  '五一假期宿舍管理安排',
     '各位同学：\n\n五一劳动节假期为5月1日至5月5日。假期期间宿舍正常开放，但请注意：\n1. 外出旅行请报备\n2. 留校同学遵守作息时间\n3. 注意人身和财物安全\n\n祝大家假期愉快！\n\n学生公寓管理中心',
     1, '全部', 1, '2025-04-25 10:30:00'),
(4,  '宿舍网络升级公告',
     '各位同学：\n\n为提升宿舍网络质量，信息中心将于2025年6月1日至6月3日对宿舍网络进行全面升级。升级期间部分楼栋可能出现网络中断，请知悉。升级完成后网速将提升至1000Mbps。\n\n信息网络中心',
     2, '全部', 1, '2025-05-25 08:00:00'),
(5,  '暑假宿舍封楼通知',
     '各位同学：\n\n2025年暑假宿舍封楼时间为7月15日至8月25日。需留校的同学请于7月10日前提交申请，经批准后统一安排至指定楼栋。离校前请关好门窗、断电断水。\n\n学生公寓管理中心',
     1, '学生', 1, '2025-06-30 09:00:00'),
(6,  '新学期宿舍缴费通知',
     '各位同学：\n\n2025-2026学年秋季学期住宿费已生成，请于2025年9月15日前完成缴费。缴费标准：四人间1200元/学期，六人间800元/学期，二人间2000元/学期。\n\n财务处',
     1, '学生', 1, '2025-08-28 10:00:00'),
(7,  '宿舍消防演练通知',
     '各位同学及宿管工作人员：\n\n学校将于2025年10月20日（周一）下午14:00在全校宿舍区开展消防应急疏散演练。届时请全体住宿学生配合参与。具体安排如下：\n1. 14:00 消防警报响起\n2. 听到警报后迅速有序撤离\n3. 到达指定集合点集合\n\n保卫处',
     2, '全部', 1, '2025-10-15 08:30:00'),
(8,  '冬季用电安全温馨提示',
     '各位同学：\n\n冬季来临，用电量增大，请注意：\n1. 禁止使用大功率电器（电暖器、电热毯等）\n2. 外出和睡前请关闭电源\n3. 不要私拉乱接电线\n4. 发现安全隐患及时报修\n\n安全第一，人人有责！\n\n学生公寓管理中心',
     4, '学生', 1, '2025-11-15 09:00:00'),
(9,  '元旦放假及宿舍安排通知',
     '各位同学：\n\n2026年元旦放假时间为1月1日至1月3日。假期期间宿舍正常开放，访客登记时间为8:00-22:00。请同学们注意安全，度过一个愉快的假期。\n\n学生公寓管理中心',
     1, '全部', 1, '2025-12-25 14:00:00'),
(10, '2026年春季开学宿舍入住须知',
     '各位同学：\n\n新学期即将开始，请于2026年2月25日至2月28日办理入住手续。入住时请携带：\n1. 学生证\n2. 住宿缴费凭证\n3. 个人生活用品\n\n报到地点：各楼栋一楼值班室\n\n学生公寓管理中心',
     1, '学生', 1, '2026-02-15 10:00:00'),
(11, '关于加强宿舍卫生管理的通知',
     '各位同学：\n\n近期卫生检查发现部分宿舍卫生状况较差。为营造良好的住宿环境，现通知如下：\n1. 每周五为宿舍卫生日\n2. 每月进行卫生评比\n3. 卫生不合格宿舍将被通报\n\n请大家共同维护宿舍环境！\n\n学生公寓管理中心',
     4, '全部', 1, '2026-03-05 08:00:00'),
(12, '宿舍空调清洗服务通知（草稿）',
     '各位同学：\n\n夏季即将到来，为保障同学们的健康，物业将统一对宿舍空调进行清洗。具体时间另行通知。',
     6, '学生', 0, '2026-03-15 16:00:00');


-- ----------------------------
-- 缴费记录数据（20+ 条）
-- ----------------------------
INSERT INTO `fee_record` (`id`, `student_id`, `fee_type`, `amount`, `pay_time`, `status`, `description`, `create_time`) VALUES
(1,  7,  '住宿费', 1200.00, '2025-02-25 14:30:00', 1, '2025春季学期四人间住宿费', '2025-02-20 10:00:00'),
(2,  8,  '住宿费', 1200.00, '2025-03-01 09:15:00', 1, '2025春季学期四人间住宿费', '2025-02-20 10:05:00'),
(3,  9,  '住宿费', 1200.00, '2025-02-26 10:00:00', 1, '2025春季学期四人间住宿费', '2025-02-21 09:30:00'),
(4,  10, '住宿费', 1200.00, '2025-03-02 15:00:00', 1, '2025春季学期四人间住宿费', '2025-02-22 14:00:00'),
(5,  11, '住宿费', 1200.00, '2025-02-28 08:30:00', 1, '2025春季学期四人间住宿费', '2025-02-25 08:20:00'),
(6,  12, '住宿费', 1200.00, '2025-03-05 11:00:00', 1, '2025春季学期四人间住宿费', '2025-03-01 10:10:00'),
(7,  13, '住宿费', 1200.00, '2025-03-06 09:00:00', 1, '2025春季学期四人间住宿费', '2025-03-01 10:15:00'),
(8,  14, '住宿费', 1200.00, NULL,                   0, '2025春季学期四人间住宿费', '2025-03-05 09:00:00'),
(9,  15, '住宿费', 1200.00, '2025-03-12 14:00:00', 1, '2025春季学期四人间住宿费', '2025-03-10 11:30:00'),
(10, 16, '住宿费', 1200.00, NULL,                   0, '2025春季学期四人间住宿费', '2025-03-15 13:40:00'),
(11, 7,  '水费',   35.50,   '2025-04-10 08:00:00', 1, '2025年3月份水费',          '2025-04-01 09:00:00'),
(12, 9,  '水费',   28.00,   '2025-04-10 08:05:00', 1, '2025年3月份水费',          '2025-04-01 09:05:00'),
(13, 11, '电费',   68.80,   '2025-05-08 10:00:00', 1, '2025年4月份电费',          '2025-05-01 08:00:00'),
(14, 13, '电费',   72.30,   '2025-05-08 10:10:00', 1, '2025年4月份电费',          '2025-05-01 08:05:00'),
(15, 7,  '电费',   55.60,   '2025-06-05 09:00:00', 1, '2025年5月份电费',          '2025-06-01 10:00:00'),
(16, 8,  '水费',   42.00,   NULL,                   0, '2025年5月份水费',          '2025-06-01 10:05:00'),
(17, 15, '维修费', 150.00,  '2025-07-01 14:00:00', 1, '热水器维修费用',           '2025-06-28 09:00:00'),
(18, 17, '电费',   89.90,   '2025-09-10 10:30:00', 1, '2025年8月份电费',          '2025-09-01 08:00:00'),
(19, 19, '水费',   31.20,   NULL,                   0, '2025年9月份水费',          '2025-10-01 09:00:00'),
(20, 21, '住宿费', 1200.00, '2025-09-05 15:00:00', 1, '2025秋季学期四人间住宿费', '2025-08-20 10:00:00'),
(21, 22, '住宿费', 1200.00, '2025-09-08 09:30:00', 1, '2025秋季学期四人间住宿费', '2025-08-20 10:05:00'),
(22, 7,  '住宿费', 1200.00, '2026-02-25 14:00:00', 1, '2026春季学期四人间住宿费', '2026-02-15 10:00:00'),
(23, 9,  '住宿费', 1200.00, '2026-02-26 09:00:00', 1, '2026春季学期四人间住宿费', '2026-02-15 10:05:00'),
(24, 11, '住宿费', 1200.00, NULL,                   0, '2026春季学期四人间住宿费', '2026-02-15 10:10:00'),
(25, 20, '维修费', 80.00,   NULL,                   0, '阳台推拉门维修费',         '2026-03-01 09:00:00');
