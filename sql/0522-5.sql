/*
 Navicat Premium Dump SQL

 Source Server         : 3rd2s
 Source Server Type    : MySQL
 Source Server Version : 80045 (8.0.45)
 Source Host           : localhost:3306
 Source Schema         : itsm

 Target Server Type    : MySQL
 Target Server Version : 80045 (8.0.45)
 File Encoding         : 65001

 Date: 22/05/2026 03:19:11
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `form_col_num` int NULL DEFAULT 1 COMMENT '表单布局（单列 双列 三列）',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------

-- ----------------------------
-- Table structure for it_knowledge
-- ----------------------------
DROP TABLE IF EXISTS `it_knowledge`;
CREATE TABLE `it_knowledge`  (
  `knowledge_id` bigint NOT NULL AUTO_INCREMENT COMMENT '文章ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标题',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '内容（富文本）',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  `source_ticket_id` bigint NULL DEFAULT NULL COMMENT '来源工单ID',
  `author_id` bigint NOT NULL COMMENT '作者ID',
  `reviewer_id` bigint NULL DEFAULT NULL COMMENT '审核人ID',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DRAFT' COMMENT '状态（DRAFT/PENDING_REVIEW/PUBLISHED/ARCHIVED）',
  `view_count` int NOT NULL DEFAULT 0 COMMENT '浏览次数',
  `like_count` int NOT NULL DEFAULT 0 COMMENT '点赞次数',
  `is_top` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '是否置顶（0否 1是）',
  `publish_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新人',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`knowledge_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_author_id`(`author_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  FULLTEXT INDEX `ft_knowledge_search`(`title`, `content`) WITH PARSER `ngram`
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '知识文章表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_knowledge
-- ----------------------------

-- ----------------------------
-- Table structure for it_knowledge_tag
-- ----------------------------
DROP TABLE IF EXISTS `it_knowledge_tag`;
CREATE TABLE `it_knowledge_tag`  (
  `tag_id` bigint NOT NULL AUTO_INCREMENT COMMENT '标签ID',
  `knowledge_id` bigint NOT NULL COMMENT '文章ID',
  `tag_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标签名称',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`tag_id`) USING BTREE,
  INDEX `idx_knowledge_id`(`knowledge_id` ASC) USING BTREE,
  INDEX `idx_tag_name`(`tag_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '知识文章标签表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_knowledge_tag
-- ----------------------------

-- ----------------------------
-- Table structure for it_notification
-- ----------------------------
DROP TABLE IF EXISTS `it_notification`;
CREATE TABLE `it_notification`  (
  `notification_id` bigint NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '通知标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '通知内容',
  `notification_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'SYSTEM' COMMENT '类型（SYSTEM/EMAIL/SMS）',
  `business_id` bigint NULL DEFAULT NULL COMMENT '关联业务ID',
  `business_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务类型（TICKET/SLA等）',
  `sender_id` bigint NOT NULL DEFAULT 0 COMMENT '发送人ID（0=系统）',
  `receiver_id` bigint NOT NULL COMMENT '接收人ID',
  `is_read` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '是否已读（0未读 1已读）',
  `read_time` datetime NULL DEFAULT NULL COMMENT '已读时间',
  `send_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'PENDING' COMMENT '发送状态（PENDING/SENT/FAILED）',
  `send_time` datetime NULL DEFAULT NULL COMMENT '发送时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `retry_count` int NOT NULL DEFAULT 0 COMMENT '重试次数',
  `template_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮件模板名称',
  PRIMARY KEY (`notification_id`) USING BTREE,
  INDEX `idx_receiver_id`(`receiver_id` ASC, `is_read` ASC) USING BTREE,
  INDEX `idx_business`(`business_id` ASC, `business_type` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_notification
-- ----------------------------

-- ----------------------------
-- Table structure for it_sla_config
-- ----------------------------
DROP TABLE IF EXISTS `it_sla_config`;
CREATE TABLE `it_sla_config`  (
  `sla_id` bigint NOT NULL AUTO_INCREMENT COMMENT 'SLA ID',
  `sla_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'SLA名称',
  `category_id` bigint NULL DEFAULT NULL COMMENT '分类ID',
  `priority` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '优先级（LOW/MEDIUM/HIGH/URGENT）',
  `response_time` int NULL DEFAULT NULL COMMENT '响应时限（分钟）',
  `resolution_time` int NULL DEFAULT NULL COMMENT '解决时限（分钟）',
  `warning_threshold` int NOT NULL DEFAULT 80 COMMENT '预警阈值（百分比）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '状态（0启用 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`sla_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'SLA配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_sla_config
-- ----------------------------

-- ----------------------------
-- Table structure for it_sla_record
-- ----------------------------
DROP TABLE IF EXISTS `it_sla_record`;
CREATE TABLE `it_sla_record`  (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `ticket_id` bigint NOT NULL COMMENT '工单ID',
  `sla_config_id` bigint NOT NULL COMMENT 'SLA配置ID',
  `sla_start_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'SLA开始时间',
  `response_deadline` datetime NULL DEFAULT NULL COMMENT '响应截止时间',
  `resolution_deadline` datetime NULL DEFAULT NULL COMMENT '解决截止时间',
  `response_actual` datetime NULL DEFAULT NULL COMMENT '实际响应时间',
  `resolution_actual` datetime NULL DEFAULT NULL COMMENT '实际解决时间',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'NORMAL' COMMENT 'SLA状态（NORMAL/WARNING/BREACHED）',
  `warning_count` int NOT NULL DEFAULT 0 COMMENT '预警次数',
  `warning_time` datetime NULL DEFAULT NULL COMMENT '最近预警时间',
  `breached_time` datetime NULL DEFAULT NULL COMMENT '超时时间',
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `idx_ticket_id`(`ticket_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'SLA记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_sla_record
-- ----------------------------

-- ----------------------------
-- Table structure for it_ticket
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket`;
CREATE TABLE `it_ticket`  (
  `ticket_id` bigint NOT NULL AUTO_INCREMENT COMMENT '工单ID',
  `ticket_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '工单编号（TK-YYYYMMDD-XXXX）',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '工单标题',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '工单描述（富文本）',
  `category_id` bigint NOT NULL COMMENT '工单分类ID',
  `sub_category_id` bigint NULL DEFAULT NULL COMMENT '子分类ID',
  `priority` tinyint(1) NOT NULL DEFAULT 3 COMMENT '优先级（1紧急 2高 3中 4低）',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DRAFT' COMMENT '工单状态（DRAFT/SUBMITTED/APPROVED/ASSIGNED/PROCESSING/RESOLVED/VERIFIED/CLOSED/REJECTED/CANCELLED）',
  `impact_scope` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '影响范围',
  `source` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'WEB' COMMENT '来源（WEB/EMAIL/PHONE/API）',
  `workflow_id` bigint NULL DEFAULT NULL COMMENT '关联流程定义ID',
  `workflow_instance_id` bigint NULL DEFAULT NULL COMMENT '关联流程实例ID',
  `current_node` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '当前流程节点',
  `creator_id` bigint NOT NULL COMMENT '创建人ID',
  `creator_dept_id` bigint NULL DEFAULT NULL COMMENT '创建人部门ID',
  `assignee_id` bigint NULL DEFAULT NULL COMMENT '当前处理人ID',
  `assignee_dept_id` bigint NULL DEFAULT NULL COMMENT '处理人部门ID',
  `approver_id` bigint NULL DEFAULT NULL COMMENT '审批人ID',
  `expected_resolve_time` datetime NULL DEFAULT NULL COMMENT '预期解决时间',
  `actual_resolve_time` datetime NULL DEFAULT NULL COMMENT '实际解决时间',
  `resolved_by` bigint NULL DEFAULT NULL COMMENT '解决人ID',
  `closed_by` bigint NULL DEFAULT NULL COMMENT '关闭人ID',
  `close_time` datetime NULL DEFAULT NULL COMMENT '关闭时间',
  `total_hours` decimal(6, 2) NULL DEFAULT 0.00 COMMENT '总工时（小时）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`ticket_id`) USING BTREE,
  UNIQUE INDEX `uk_ticket_no`(`ticket_no` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_creator_id`(`creator_id` ASC) USING BTREE,
  INDEX `idx_assignee_id`(`assignee_id` ASC) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_priority`(`priority` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_expected_resolve`(`expected_resolve_time` ASC) USING BTREE,
  FULLTEXT INDEX `ft_ticket_search`(`title`, `description`) WITH PARSER `ngram`
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单主表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket
-- ----------------------------
INSERT INTO `it_ticket` VALUES (1, 'TK-20260516-0006', '核心交换机网络故障', '3楼核心交换机出现间歇性断连', 11, NULL, 1, 'DRAFT', NULL, 'WEB', NULL, NULL, NULL, 1, 103, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, '0', 'admin', '2026-05-16 20:28:07', 'admin', '2026-05-16 21:57:56', NULL);

-- ----------------------------
-- Table structure for it_ticket_attachment
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket_attachment`;
CREATE TABLE `it_ticket_attachment`  (
  `attachment_id` bigint NOT NULL AUTO_INCREMENT COMMENT '附件ID',
  `ticket_id` bigint NOT NULL COMMENT '工单ID',
  `file_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '文件名',
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '文件路径',
  `file_size` bigint NOT NULL COMMENT '文件大小（字节）',
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '文件类型（扩展名）',
  `upload_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '上传人',
  `upload_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '上传时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  PRIMARY KEY (`attachment_id`) USING BTREE,
  INDEX `idx_ticket_id`(`ticket_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单附件表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket_attachment
-- ----------------------------

-- ----------------------------
-- Table structure for it_ticket_category
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket_category`;
CREATE TABLE `it_ticket_category`  (
  `category_id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `category_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类名称',
  `parent_id` bigint NOT NULL DEFAULT 0 COMMENT '父分类ID（0为顶级）',
  `ancestors` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '祖级列表',
  `order_num` int NOT NULL DEFAULT 0 COMMENT '排序号',
  `workflow_id` bigint NULL DEFAULT NULL COMMENT '关联默认流程ID',
  `sla_config_id` bigint NULL DEFAULT NULL COMMENT '关联SLA配置ID',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类图标',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`category_id`) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket_category
-- ----------------------------
INSERT INTO `it_ticket_category` VALUES (1, '硬件故障', 0, '0', 1, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (2, '软件问题', 0, '0', 2, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (3, '网络问题', 0, '0', 3, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (4, '账号权限', 0, '0', 4, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (5, '服务请求', 0, '0', 5, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (10, '服务器故障', 1, '0,1', 1, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (11, '网络设备故障', 1, '0,1', 2, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (12, '终端设备故障', 1, '0,1', 3, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (20, '系统软件', 2, '0,2', 1, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (21, '应用软件', 2, '0,2', 2, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (22, '中间件', 2, '0,2', 3, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (30, '网络连接', 3, '0,3', 1, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (31, 'VPN', 3, '0,3', 2, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (32, 'DNS', 3, '0,3', 3, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (40, '账号申请', 4, '0,4', 1, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (41, '权限变更', 4, '0,4', 2, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (42, '密码重置', 4, '0,4', 3, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (50, '资源申请', 5, '0,5', 1, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (51, '配置变更', 5, '0,5', 2, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);
INSERT INTO `it_ticket_category` VALUES (52, '信息查询', 5, '0,5', 3, 1, NULL, NULL, '0', '0', 'admin', '2026-05-16 20:20:30', '', '2026-05-22 03:03:13', NULL);

-- ----------------------------
-- Table structure for it_ticket_change_log
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket_change_log`;
CREATE TABLE `it_ticket_change_log`  (
  `change_id` bigint NOT NULL AUTO_INCREMENT COMMENT '变更ID',
  `ticket_id` bigint NOT NULL COMMENT '工单ID',
  `field_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '变更字段名',
  `field_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '字段中文名',
  `old_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '变更前值',
  `new_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '变更后值',
  `change_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'UPDATE' COMMENT '变更类型（UPDATE/ADD/REMOVE）',
  `change_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '变更人',
  `change_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '变更时间',
  PRIMARY KEY (`change_id`) USING BTREE,
  INDEX `idx_ticket_id`(`ticket_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单变更记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket_change_log
-- ----------------------------

-- ----------------------------
-- Table structure for it_ticket_comment
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket_comment`;
CREATE TABLE `it_ticket_comment`  (
  `comment_id` bigint NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `ticket_id` bigint NOT NULL COMMENT '工单ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '评论内容',
  `comment_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '类型（1普通 2内部备注）',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父评论ID（支持回复）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '评论人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新人',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`comment_id`) USING BTREE,
  INDEX `idx_ticket_id`(`ticket_id` ASC) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket_comment
-- ----------------------------

-- ----------------------------
-- Table structure for it_ticket_evaluation
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket_evaluation`;
CREATE TABLE `it_ticket_evaluation`  (
  `evaluation_id` bigint NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `ticket_id` bigint NOT NULL COMMENT '工单ID',
  `satisfaction` tinyint(1) NOT NULL COMMENT '满意度（1-5星）',
  `response_speed` tinyint(1) NULL DEFAULT NULL COMMENT '响应速度评分',
  `service_attitude` tinyint(1) NULL DEFAULT NULL COMMENT '服务态度评分',
  `resolve_quality` tinyint(1) NULL DEFAULT NULL COMMENT '解决质量评分',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评价内容',
  `evaluator_id` bigint NOT NULL COMMENT '评价人ID',
  `evaluate_time` datetime NOT NULL COMMENT '评价时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新人',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`evaluation_id`) USING BTREE,
  UNIQUE INDEX `uk_ticket_id`(`ticket_id` ASC) USING BTREE,
  INDEX `idx_evaluator_id`(`evaluator_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单评价表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket_evaluation
-- ----------------------------

-- ----------------------------
-- Table structure for it_ticket_log
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket_log`;
CREATE TABLE `it_ticket_log`  (
  `log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `ticket_id` bigint NOT NULL COMMENT '工单ID',
  `ticket_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单编号',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作类型（SUBMIT/APPROVE/REJECT/ASSIGN/START_PROCESS/RESOLVE/VERIFY/REOPEN/CLOSE/REDRAFT/CANCEL/CREATE/UPDATE/DELETE）',
  `action_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作名称',
  `from_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原状态',
  `to_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '目标状态',
  `operator_id` bigint NOT NULL COMMENT '操作人ID',
  `operator_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作人姓名',
  `comment` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作备注',
  `operate_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  PRIMARY KEY (`log_id`) USING BTREE,
  INDEX `idx_ticket_id`(`ticket_id` ASC) USING BTREE,
  INDEX `idx_action`(`action` ASC) USING BTREE,
  INDEX `idx_operate_time`(`operate_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单操作日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket_log
-- ----------------------------

-- ----------------------------
-- Table structure for it_ticket_process_log
-- ----------------------------
DROP TABLE IF EXISTS `it_ticket_process_log`;
CREATE TABLE `it_ticket_process_log`  (
  `log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `ticket_id` bigint NOT NULL COMMENT '工单ID',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作类型（ASSIGN/PROCESS/TRANSFER/RESOLVE/VERIFY等）',
  `action_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作名称',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '处理内容（富文本）',
  `from_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原状态',
  `to_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '新状态',
  `from_assignee` bigint NULL DEFAULT NULL COMMENT '原处理人ID',
  `to_assignee` bigint NULL DEFAULT NULL COMMENT '新处理人ID',
  `work_hours` decimal(4, 2) NULL DEFAULT NULL COMMENT '工时（小时）',
  `operator_id` bigint NOT NULL COMMENT '操作人ID',
  `operator_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作人姓名',
  `operate_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  PRIMARY KEY (`log_id`) USING BTREE,
  INDEX `idx_ticket_id`(`ticket_id` ASC) USING BTREE,
  INDEX `idx_operator_id`(`operator_id` ASC) USING BTREE,
  INDEX `idx_operate_time`(`operate_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '工单处理记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of it_ticket_process_log
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'false', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (9, '用户管理-密码字符范围', 'sys.account.chrtype', '0', 'Y', 'admin', '2026-05-16 20:20:30', '', NULL, '默认任意字符范围，0任意（密码可以输入任意字符），1数字（密码只能为0-9数字），2英文字母（密码只能为a-z和A-Z字母），3字母和数字（密码必须包含字母，数字）,4字母数字和特殊字符（目前支持的特殊字符包括：~!@#$%^&*()-=_+）');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 140 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 1, '紧急', '1', 'itsm_ticket_priority', 'danger', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (101, 2, '高', '2', 'itsm_ticket_priority', 'warning', 'warning', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (102, 3, '中', '3', 'itsm_ticket_priority', 'primary', 'primary', 'Y', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (103, 4, '低', '4', 'itsm_ticket_priority', 'info', 'info', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (104, 1, '草稿', 'DRAFT', 'itsm_ticket_status', 'info', 'info', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (105, 2, '已提交', 'SUBMITTED', 'itsm_ticket_status', 'primary', 'primary', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (106, 3, '已审批', 'APPROVED', 'itsm_ticket_status', 'success', 'success', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (107, 4, '已分配', 'ASSIGNED', 'itsm_ticket_status', 'primary', 'primary', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (108, 5, '处理中', 'PROCESSING', 'itsm_ticket_status', 'warning', 'warning', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (109, 6, '已解决', 'RESOLVED', 'itsm_ticket_status', 'success', 'success', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (110, 7, '已验证', 'VERIFIED', 'itsm_ticket_status', 'success', 'success', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (111, 8, '已关闭', 'CLOSED', 'itsm_ticket_status', 'info', 'info', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (112, 9, '已驳回', 'REJECTED', 'itsm_ticket_status', 'danger', 'danger', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (113, 10, '已取消', 'CANCELLED', 'itsm_ticket_status', 'info', 'info', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (114, 1, 'Web端', 'WEB', 'itsm_ticket_source', 'primary', 'primary', 'Y', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (115, 2, '邮件', 'EMAIL', 'itsm_ticket_source', 'info', 'info', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (116, 3, '电话', 'PHONE', 'itsm_ticket_source', 'warning', 'warning', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (117, 4, 'API', 'API', 'itsm_ticket_source', 'info', 'info', 'N', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (118, 1, '草稿', 'DRAFT', 'itsm_knowledge_status', '', 'default', 'N', '0', 'admin', '2026-05-18 10:16:53', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (119, 2, '待审核', 'PENDING_REVIEW', 'itsm_knowledge_status', '', 'warning', 'N', '0', 'admin', '2026-05-18 10:16:53', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (120, 3, '已发布', 'PUBLISHED', 'itsm_knowledge_status', '', 'success', 'N', '0', 'admin', '2026-05-18 10:16:53', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (121, 4, '已归档', 'ARCHIVED', 'itsm_knowledge_status', '', 'info', 'N', '0', 'admin', '2026-05-18 10:16:53', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (122, 1, '开始节点', 'START', 'itsm_workflow_node_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (123, 2, '结束节点', 'END', 'itsm_workflow_node_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (124, 3, '审批节点', 'APPROVAL', 'itsm_workflow_node_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (125, 4, '分配节点', 'ASSIGN', 'itsm_workflow_node_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (126, 5, '处理节点', 'PROCESS', 'itsm_workflow_node_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (127, 6, '审核节点', 'REVIEW', 'itsm_workflow_node_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (128, 1, '运行中', 'RUNNING', 'itsm_workflow_instance_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (129, 2, '已完成', 'COMPLETED', 'itsm_workflow_instance_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (130, 3, '已终止', 'TERMINATED', 'itsm_workflow_instance_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (131, 1, '待处理', 'PENDING', 'itsm_workflow_task_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (132, 2, '已完成', 'COMPLETED', 'itsm_workflow_task_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (133, 3, '已取消', 'CANCELLED', 'itsm_workflow_task_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (134, 1, '系统通知', 'SYSTEM', 'itsm_notification_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (135, 2, '邮件通知', 'EMAIL', 'itsm_notification_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (136, 3, '短信通知', 'SMS', 'itsm_notification_type', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (137, 1, '正常', 'NORMAL', 'itsm_sla_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (138, 2, '预警', 'WARNING', 'itsm_sla_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (139, 3, '超时', 'BREACHED', 'itsm_sla_status', NULL, NULL, 'N', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 112 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2026-05-16 20:20:30', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (100, '工单优先级', 'itsm_ticket_priority', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (101, '工单状态', 'itsm_ticket_status', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (102, '工单来源', 'itsm_ticket_source', '0', 'admin', '2026-05-16 20:20:31', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (103, '知识文章状态', 'itsm_knowledge_status', '0', 'admin', '2026-05-18 10:16:53', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (104, '流程节点类型', 'itsm_workflow_node_type', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (105, '流程实例状态', 'itsm_workflow_instance_status', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (106, '流程任务状态', 'itsm_workflow_task_status', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (107, '通知类型', 'itsm_notification_type', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (108, 'SLA状态', 'itsm_sla_status', '0', 'admin', '2026-05-22 02:55:10', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_job` VALUES (4, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', '0 0/5 * * * ?', '3', '1', '0', 'admin', '2026-05-18 01:42:46', '', NULL, '每5分钟扫描SLA记录，检测预警和超时');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '异常信息',
  `start_time` datetime NULL DEFAULT NULL COMMENT '执行开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '执行结束时间',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------
INSERT INTO `sys_job_log` VALUES (1, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：66毫秒', '1', 'java.lang.reflect.InvocationTargetException\r\n	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:119)\r\n	at java.base/java.lang.reflect.Method.invoke(Method.java:565)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:61)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:33)\r\n	at com.itsm.quartz.util.QuartzDisallowConcurrentExecution.doExecute(QuartzDisallowConcurrentExecution.java:19)\r\n	at com.itsm.quartz.util.AbstractQuartzJob.execute(AbstractQuartzJob.java:42)\r\n	at org.quartz.core.JobRunShell.run(JobRunShell.java:203)\r\n	at org.quartz.simpl.SimpleThreadPool$WorkerThread.run(SimpleThreadPool.java:566)\r\nCaused by: org.springframework.jdbc.BadSqlGrammarException: \r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\r\n### The error may exist in file [D:\\Dev\\Project\\ITSM\\itsm-ticket\\target\\classes\\mapper\\ticket\\ItSlaRecordMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: select record_id, ticket_id, sla_config_id, sla_start_time, response_deadline,                resolution_deadline, response_actual, resolution_actual, status,                warning_count, warning_time, breached_time         from it_sla_record               where status in (\'NORMAL\', \'WARNING\')         order by sla_start_time\r\n### Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\n; bad SQL grammar []\r\n	at org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\r\n	at org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\r\n	at org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\r\n	at org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSession', '2026-05-22 02:30:00', '2026-05-22 02:30:00', '2026-05-22 02:30:00');
INSERT INTO `sys_job_log` VALUES (2, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：92毫秒', '1', 'java.lang.reflect.InvocationTargetException\r\n	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:119)\r\n	at java.base/java.lang.reflect.Method.invoke(Method.java:565)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:61)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:33)\r\n	at com.itsm.quartz.util.QuartzDisallowConcurrentExecution.doExecute(QuartzDisallowConcurrentExecution.java:19)\r\n	at com.itsm.quartz.util.AbstractQuartzJob.execute(AbstractQuartzJob.java:42)\r\n	at org.quartz.core.JobRunShell.run(JobRunShell.java:203)\r\n	at org.quartz.simpl.SimpleThreadPool$WorkerThread.run(SimpleThreadPool.java:566)\r\nCaused by: org.springframework.jdbc.BadSqlGrammarException: \r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\r\n### The error may exist in file [D:\\Dev\\Project\\ITSM\\itsm-ticket\\target\\classes\\mapper\\ticket\\ItSlaRecordMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: select record_id, ticket_id, sla_config_id, sla_start_time, response_deadline,                resolution_deadline, response_actual, resolution_actual, status,                warning_count, warning_time, breached_time         from it_sla_record               where status in (\'NORMAL\', \'WARNING\')         order by sla_start_time\r\n### Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\n; bad SQL grammar []\r\n	at org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\r\n	at org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\r\n	at org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\r\n	at org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSession', '2026-05-22 02:35:00', '2026-05-22 02:35:00', '2026-05-22 02:35:00');
INSERT INTO `sys_job_log` VALUES (3, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：7毫秒', '1', 'java.lang.reflect.InvocationTargetException\r\n	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:119)\r\n	at java.base/java.lang.reflect.Method.invoke(Method.java:565)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:61)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:33)\r\n	at com.itsm.quartz.util.QuartzDisallowConcurrentExecution.doExecute(QuartzDisallowConcurrentExecution.java:19)\r\n	at com.itsm.quartz.util.AbstractQuartzJob.execute(AbstractQuartzJob.java:42)\r\n	at org.quartz.core.JobRunShell.run(JobRunShell.java:203)\r\n	at org.quartz.simpl.SimpleThreadPool$WorkerThread.run(SimpleThreadPool.java:566)\r\nCaused by: org.springframework.jdbc.BadSqlGrammarException: \r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\r\n### The error may exist in file [D:\\Dev\\Project\\ITSM\\itsm-ticket\\target\\classes\\mapper\\ticket\\ItSlaRecordMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: select record_id, ticket_id, sla_config_id, sla_start_time, response_deadline,                resolution_deadline, response_actual, resolution_actual, status,                warning_count, warning_time, breached_time         from it_sla_record               where status in (\'NORMAL\', \'WARNING\')         order by sla_start_time\r\n### Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\n; bad SQL grammar []\r\n	at org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\r\n	at org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\r\n	at org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\r\n	at org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSession', '2026-05-22 02:40:00', '2026-05-22 02:40:00', '2026-05-22 02:40:00');
INSERT INTO `sys_job_log` VALUES (4, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：4毫秒', '1', 'java.lang.reflect.InvocationTargetException\r\n	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:119)\r\n	at java.base/java.lang.reflect.Method.invoke(Method.java:565)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:61)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:33)\r\n	at com.itsm.quartz.util.QuartzDisallowConcurrentExecution.doExecute(QuartzDisallowConcurrentExecution.java:19)\r\n	at com.itsm.quartz.util.AbstractQuartzJob.execute(AbstractQuartzJob.java:42)\r\n	at org.quartz.core.JobRunShell.run(JobRunShell.java:203)\r\n	at org.quartz.simpl.SimpleThreadPool$WorkerThread.run(SimpleThreadPool.java:566)\r\nCaused by: org.springframework.jdbc.BadSqlGrammarException: \r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\r\n### The error may exist in file [D:\\Dev\\Project\\ITSM\\itsm-ticket\\target\\classes\\mapper\\ticket\\ItSlaRecordMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: select record_id, ticket_id, sla_config_id, sla_start_time, response_deadline,                resolution_deadline, response_actual, resolution_actual, status,                warning_count, warning_time, breached_time         from it_sla_record               where status in (\'NORMAL\', \'WARNING\')         order by sla_start_time\r\n### Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\n; bad SQL grammar []\r\n	at org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\r\n	at org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\r\n	at org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\r\n	at org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSession', '2026-05-22 02:45:00', '2026-05-22 02:45:00', '2026-05-22 02:45:00');
INSERT INTO `sys_job_log` VALUES (5, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：7毫秒', '1', 'java.lang.reflect.InvocationTargetException\r\n	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:119)\r\n	at java.base/java.lang.reflect.Method.invoke(Method.java:565)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:61)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:33)\r\n	at com.itsm.quartz.util.QuartzDisallowConcurrentExecution.doExecute(QuartzDisallowConcurrentExecution.java:19)\r\n	at com.itsm.quartz.util.AbstractQuartzJob.execute(AbstractQuartzJob.java:42)\r\n	at org.quartz.core.JobRunShell.run(JobRunShell.java:203)\r\n	at org.quartz.simpl.SimpleThreadPool$WorkerThread.run(SimpleThreadPool.java:566)\r\nCaused by: org.springframework.jdbc.BadSqlGrammarException: \r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\r\n### The error may exist in file [D:\\Dev\\Project\\ITSM\\itsm-ticket\\target\\classes\\mapper\\ticket\\ItSlaRecordMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: select record_id, ticket_id, sla_config_id, sla_start_time, response_deadline,                resolution_deadline, response_actual, resolution_actual, status,                warning_count, warning_time, breached_time         from it_sla_record               where status in (\'NORMAL\', \'WARNING\')         order by sla_start_time\r\n### Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\n; bad SQL grammar []\r\n	at org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\r\n	at org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\r\n	at org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\r\n	at org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSession', '2026-05-22 02:50:00', '2026-05-22 02:50:00', '2026-05-22 02:50:00');
INSERT INTO `sys_job_log` VALUES (6, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：8毫秒', '1', 'java.lang.reflect.InvocationTargetException\r\n	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:119)\r\n	at java.base/java.lang.reflect.Method.invoke(Method.java:565)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:61)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:33)\r\n	at com.itsm.quartz.util.QuartzDisallowConcurrentExecution.doExecute(QuartzDisallowConcurrentExecution.java:19)\r\n	at com.itsm.quartz.util.AbstractQuartzJob.execute(AbstractQuartzJob.java:42)\r\n	at org.quartz.core.JobRunShell.run(JobRunShell.java:203)\r\n	at org.quartz.simpl.SimpleThreadPool$WorkerThread.run(SimpleThreadPool.java:566)\r\nCaused by: org.springframework.jdbc.BadSqlGrammarException: \r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\r\n### The error may exist in file [D:\\Dev\\Project\\ITSM\\itsm-ticket\\target\\classes\\mapper\\ticket\\ItSlaRecordMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: select record_id, ticket_id, sla_config_id, sla_start_time, response_deadline,                resolution_deadline, response_actual, resolution_actual, status,                warning_count, warning_time, breached_time         from it_sla_record               where status in (\'NORMAL\', \'WARNING\')         order by sla_start_time\r\n### Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\n; bad SQL grammar []\r\n	at org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\r\n	at org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\r\n	at org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\r\n	at org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSession', '2026-05-22 02:55:00', '2026-05-22 02:55:00', '2026-05-22 02:55:00');
INSERT INTO `sys_job_log` VALUES (7, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：8毫秒', '1', 'java.lang.reflect.InvocationTargetException\r\n	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:119)\r\n	at java.base/java.lang.reflect.Method.invoke(Method.java:565)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:61)\r\n	at com.itsm.quartz.util.JobInvokeUtil.invokeMethod(JobInvokeUtil.java:33)\r\n	at com.itsm.quartz.util.QuartzDisallowConcurrentExecution.doExecute(QuartzDisallowConcurrentExecution.java:19)\r\n	at com.itsm.quartz.util.AbstractQuartzJob.execute(AbstractQuartzJob.java:42)\r\n	at org.quartz.core.JobRunShell.run(JobRunShell.java:203)\r\n	at org.quartz.simpl.SimpleThreadPool$WorkerThread.run(SimpleThreadPool.java:566)\r\nCaused by: org.springframework.jdbc.BadSqlGrammarException: \r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\r\n### The error may exist in file [D:\\Dev\\Project\\ITSM\\itsm-ticket\\target\\classes\\mapper\\ticket\\ItSlaRecordMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: select record_id, ticket_id, sla_config_id, sla_start_time, response_deadline,                resolution_deadline, response_actual, resolution_actual, status,                warning_count, warning_time, breached_time         from it_sla_record               where status in (\'NORMAL\', \'WARNING\')         order by sla_start_time\r\n### Cause: java.sql.SQLSyntaxErrorException: Table \'itsm.it_sla_record\' doesn\'t exist\n; bad SQL grammar []\r\n	at org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\r\n	at org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\r\n	at org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\r\n	at org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSession', '2026-05-22 03:00:00', '2026-05-22 03:00:00', '2026-05-22 03:00:00');
INSERT INTO `sys_job_log` VALUES (8, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：6毫秒', '0', '', '2026-05-22 03:05:00', '2026-05-22 03:05:00', '2026-05-22 03:05:00');
INSERT INTO `sys_job_log` VALUES (9, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：4毫秒', '0', '', '2026-05-22 03:10:00', '2026-05-22 03:10:00', '2026-05-22 03:10:00');
INSERT INTO `sys_job_log` VALUES (10, 'SLA监控任务', 'DEFAULT', 'slaMonitorJob.checkSlaStatus()', 'SLA监控任务 总共耗时：8毫秒', '0', '', '2026-05-22 03:15:00', '2026-05-22 03:15:00', '2026-05-22 03:15:00');

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Curl 8.18.0', '', '0', '登录成功', '2026-05-16 20:21:46');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Curl 8.18.0', '', '0', '登录成功', '2026-05-16 20:24:20');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Curl 8.18.0', '', '0', '登录成功', '2026-05-16 20:26:18');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2080 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2026-05-16 20:20:29', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2026-05-16 20:20:29', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2026-05-16 20:20:29', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin', '2026-05-16 20:20:29', '', NULL, '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2026-05-16 20:20:29', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2026-05-16 20:20:29', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2026-05-16 20:20:29', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2026-05-16 20:20:29', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2026-05-16 20:20:29', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2026-05-16 20:20:29', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2026-05-16 20:20:29', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2026-05-16 20:20:29', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2026-05-16 20:20:29', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2026-05-16 20:20:29', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2026-05-16 20:20:29', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2026-05-16 20:20:29', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2026-05-16 20:20:29', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2026-05-16 20:20:29', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2026-05-16 20:20:29', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2026-05-16 20:20:29', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2026-05-16 20:20:29', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2026-05-16 20:20:29', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2026-05-16 20:20:29', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2026-05-16 20:20:29', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, 'IT运维工单', 0, 10, 'itsm', NULL, NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'guide', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2001, '工单仪表盘', 2000, 1, 'dashboard', 'itsm/dashboard/index', NULL, 'ItsmDashboard', 1, 0, 'C', '0', '0', 'itsm:dashboard:view', 'dashboard', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2002, '工单管理', 2000, 2, 'ticket', 'itsm/ticket/index', NULL, 'ItsmTicket', 1, 0, 'C', '0', '0', 'itsm:ticket:list', 'component', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2003, '工单查询', 2002, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:ticket:query', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '工单新增', 2002, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:ticket:add', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2005, '工单修改', 2002, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:ticket:edit', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '工单删除', 2002, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:ticket:remove', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2007, '工单导出', 2002, 5, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:ticket:export', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2008, '工单分配', 2002, 6, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:ticket:assign', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2009, '工单审批', 2002, 7, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:ticket:approve', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2010, '工单分类', 2000, 3, 'category', 'itsm/category/index', NULL, 'ItsmCategory', 1, 0, 'C', '0', '0', 'itsm:category:list', 'tree-table', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2011, '分类查询', 2010, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:category:query', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2012, '分类新增', 2010, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:category:add', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2013, '分类修改', 2010, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:category:edit', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2014, '分类删除', 2010, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:category:remove', '#', 'admin', '2026-05-16 20:20:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2015, '知识库', 2000, 7, 'knowledge', 'itsm/knowledge/index', NULL, 'ItsmKnowledge', 1, 0, 'C', '0', '0', 'itsm:knowledge:list', 'notebook', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2016, '知识查询', 2015, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:query', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2017, '知识新增', 2015, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:add', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2018, '知识修改', 2015, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:edit', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2019, '知识删除', 2015, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:remove', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2020, '知识审核', 2015, 5, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:review', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2021, '知识发布', 2015, 6, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:publish', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2022, '评论列表', 2002, 10, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:list', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2023, '评论新增', 2002, 11, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:add', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2024, '评论删除', 2002, 12, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:remove', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2025, '评价列表', 2002, 13, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:list', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2026, '评价新增', 2002, 14, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:add', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2027, '评价查询', 2002, 15, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:query', '#', 'admin', '2026-05-18 10:16:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2028, '流程管理', 2000, 4, 'workflow', 'itsm/workflow/index', NULL, 'ItsmWorkflow', 1, 0, 'C', '0', '0', 'itsm:workflow:list', 'cascader', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2029, '流程查询', 2028, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:workflow:query', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2030, '流程新增', 2028, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:workflow:add', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2031, '流程修改', 2028, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:workflow:edit', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2032, '流程删除', 2028, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:workflow:remove', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2033, 'SLA管理', 2000, 5, 'sla', 'itsm/sla/config', NULL, 'ItsmSla', 1, 0, 'C', '0', '0', 'itsm:sla:list', 'time-range', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2034, 'SLA查询', 2033, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:sla:query', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2035, 'SLA新增', 2033, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:sla:add', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2036, 'SLA修改', 2033, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:sla:edit', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2037, 'SLA删除', 2033, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:sla:remove', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2038, '通知中心', 2000, 6, 'notification', 'itsm/notification/index', NULL, 'ItsmNotification', 1, 0, 'C', '0', '0', 'itsm:notification:list', 'message', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2039, '通知查询', 2038, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:notification:query', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2040, '通知删除', 2038, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:notification:remove', '#', 'admin', '2026-05-22 02:55:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2041, '知识库', 2000, 7, 'knowledge', 'itsm/knowledge/index', NULL, 'ItsmKnowledge', 1, 0, 'C', '0', '0', 'itsm:knowledge:list', 'notebook', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2042, '知识查询', 2041, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:query', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2043, '知识新增', 2041, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:add', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2044, '知识修改', 2041, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:edit', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2045, '知识删除', 2041, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:remove', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2046, '知识审核', 2041, 5, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:review', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2047, '知识发布', 2041, 6, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:publish', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2048, '评论列表', 2002, 10, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:list', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2049, '评论新增', 2002, 11, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:add', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2050, '评论删除', 2002, 12, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:remove', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2051, '评价列表', 2002, 13, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:list', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2052, '评价新增', 2002, 14, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:add', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2053, '评价查询', 2002, 15, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:query', '#', 'admin', '2026-05-22 02:55:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2054, '知识库', 2000, 7, 'knowledge', 'itsm/knowledge/index', NULL, 'ItsmKnowledge', 1, 0, 'C', '0', '0', 'itsm:knowledge:list', 'notebook', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2055, '知识查询', 2054, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:query', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2056, '知识新增', 2054, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:add', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2057, '知识修改', 2054, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:edit', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2058, '知识删除', 2054, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:remove', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2059, '知识审核', 2054, 5, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:review', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2060, '知识发布', 2054, 6, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:publish', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2061, '评论列表', 2002, 10, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:list', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2062, '评论新增', 2002, 11, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:add', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2063, '评论删除', 2002, 12, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:remove', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2064, '评价列表', 2002, 13, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:list', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2065, '评价新增', 2002, 14, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:add', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2066, '评价查询', 2002, 15, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:query', '#', 'admin', '2026-05-22 03:04:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2067, '知识库', 2000, 7, 'knowledge', 'itsm/knowledge/index', NULL, 'ItsmKnowledge', 1, 0, 'C', '0', '0', 'itsm:knowledge:list', 'notebook', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2068, '知识查询', 2067, 1, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:query', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2069, '知识新增', 2067, 2, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:add', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2070, '知识修改', 2067, 3, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:edit', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2071, '知识删除', 2067, 4, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:remove', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2072, '知识审核', 2067, 5, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:review', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2073, '知识发布', 2067, 6, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:knowledge:publish', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2074, '评论列表', 2002, 10, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:list', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2075, '评论新增', 2002, 11, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:add', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2076, '评论删除', 2002, 12, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:comment:remove', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2077, '评价列表', 2002, 13, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:list', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2078, '评价新增', 2002, 14, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:add', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2079, '评价查询', 2002, 15, '', NULL, NULL, NULL, 1, 0, 'F', '0', '0', 'itsm:evaluation:query', '#', 'admin', '2026-05-22 03:04:44', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2026-05-16 20:20:30', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2026-05-16 20:20:30', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (3, '若依开源框架介绍', '1', 0x3C703E3C7370616E207374796C653D22636F6C6F723A20726762283233302C20302C2030293B223EE9A1B9E79BAEE4BB8BE7BB8D3C2F7370616E3E3C2F703E3C703E3C666F6E7420636F6C6F723D2223333333333333223E52756F5969E5BC80E6BA90E9A1B9E79BAEE698AFE4B8BAE4BC81E4B89AE794A8E688B7E5AE9AE588B6E79A84E5908EE58FB0E8849AE6898BE69EB6E6A186E69EB6EFBC8CE4B8BAE4BC81E4B89AE68993E980A0E79A84E4B880E7AB99E5BC8FE8A7A3E586B3E696B9E6A188EFBC8CE9998DE4BD8EE4BC81E4B89AE5BC80E58F91E68890E69CACEFBC8CE68F90E58D87E5BC80E58F91E69588E78E87E38082E4B8BBE8A681E58C85E68BACE794A8E688B7E7AEA1E79086E38081E8A792E889B2E7AEA1E79086E38081E983A8E997A8E7AEA1E79086E38081E88F9CE58D95E7AEA1E79086E38081E58F82E695B0E7AEA1E79086E38081E5AD97E585B8E7AEA1E79086E380813C2F666F6E743E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE5B297E4BD8DE7AEA1E790863C2F7370616E3E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE38081E5AE9AE697B6E4BBBBE58AA13C2F7370616E3E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE380813C2F7370616E3E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE69C8DE58AA1E79B91E68EA7E38081E799BBE5BD95E697A5E5BF97E38081E6938DE4BD9CE697A5E5BF97E38081E4BBA3E7A081E7949FE68890E7AD89E58A9FE883BDE38082E585B6E4B8ADEFBC8CE8BF98E694AFE68C81E5A49AE695B0E68DAEE6BA90E38081E695B0E68DAEE69D83E99990E38081E59BBDE99985E58C96E380815265646973E7BC93E5AD98E38081446F636B6572E983A8E7BDB2E38081E6BB91E58AA8E9AA8CE8AF81E7A081E38081E7ACACE4B889E696B9E8AEA4E8AF81E799BBE5BD95E38081E58886E5B883E5BC8FE4BA8BE58AA1E380813C2F7370616E3E3C666F6E7420636F6C6F723D2223333333333333223EE58886E5B883E5BC8FE69687E4BBB6E5AD98E582A83C2F666F6E743E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE38081E58886E5BA93E58886E8A1A8E5A484E79086E7AD89E68A80E69CAFE789B9E782B9E380823C2F7370616E3E3C2F703E3C703E3C696D67207372633D2268747470733A2F2F666F727564612E67697465652E636F6D2F696D616765732F313737333933313834383334323433393033322F61346432323331335F313831353039352E706E6722207374796C653D2277696474683A20363470783B223E3C62723E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A20726762283233302C20302C2030293B223EE5AE98E7BD91E58F8AE6BC94E7A4BA3C2F7370616E3E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE88BA5E4BE9DE5AE98E7BD91E59CB0E59D80EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F72756F79692E7669703C2F613E3C6120687265663D22687474703A2F2F72756F79692E76697022207461726765743D225F626C616E6B223E3C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE88BA5E4BE9DE69687E6A1A3E59CB0E59D80EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F646F632E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F646F632E72756F79692E7669703C2F613E3C62723E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E4B88DE58886E7A6BBE78988E38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F64656D6F2E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F64656D6F2E72756F79692E7669703C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E58886E7A6BBE78988E69CACE38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F7675652E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F7675652E72756F79692E7669703C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E5BEAEE69C8DE58AA1E78988E38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F636C6F75642E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F636C6F75642E72756F79692E7669703C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E7A7BBE58AA8E7ABAFE78988E38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F68352E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F68352E72756F79692E7669703C2F613E3C2F703E3C703E3C6272207374796C653D22636F6C6F723A207267622834382C2034392C203531293B20666F6E742D66616D696C793A202671756F743B48656C766574696361204E6575652671756F743B2C2048656C7665746963612C20417269616C2C2073616E732D73657269663B20666F6E742D73697A653A20313270783B223E3C2F703E, '0', 'admin', '2026-05-16 20:20:30', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_notice_read
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice_read`;
CREATE TABLE `sys_notice_read`  (
  `read_id` bigint NOT NULL AUTO_INCREMENT COMMENT '已读主键',
  `notice_id` int NOT NULL COMMENT '公告id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `read_time` datetime NOT NULL COMMENT '阅读时间',
  PRIMARY KEY (`read_id`) USING BTREE,
  UNIQUE INDEX `uk_user_notice`(`user_id` ASC, `notice_id` ASC) USING BTREE COMMENT '同一用户同一公告只记录一次'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '公告已读记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice_read
-- ----------------------------

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '工单管理', 1, 'com.itsm.web.controller.itsm.ItTicketController.add()', 'POST', 1, 'admin', '研发部门', '/itsm/ticket', '127.0.0.1', '内网IP', '{\"categoryId\":11,\"createBy\":\"admin\",\"creatorDeptId\":103,\"creatorId\":1,\"description\":\"3¥���Ľ��������ּ�Ъ�Զ�����Ӱ���з����źͲ��Բ�������\",\"params\":{},\"priority\":1,\"source\":\"WEB\",\"status\":\"DRAFT\",\"ticketId\":1,\"ticketNo\":\"TK-20260516-0003\",\"title\":\"���Ľ������������\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-05-16 20:21:46', 32);
INSERT INTO `sys_oper_log` VALUES (101, '工单管理', 1, 'com.itsm.web.controller.itsm.ItTicketController.add()', 'POST', 1, 'admin', '研发部门', '/itsm/ticket', '127.0.0.1', '内网IP', '{\"categoryId\":11,\"createBy\":\"admin\",\"creatorDeptId\":103,\"creatorId\":1,\"description\":\"3¥���Ľ��������ּ�Ъ�Զ���\",\"params\":{},\"priority\":1,\"source\":\"WEB\",\"status\":\"DRAFT\",\"ticketId\":2,\"ticketNo\":\"TK-20260516-0004\",\"title\":\"���Ľ������������\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-05-16 20:24:20', 7);
INSERT INTO `sys_oper_log` VALUES (102, '工单管理', 1, 'com.itsm.web.controller.itsm.ItTicketController.add()', 'POST', 1, 'admin', '研发部门', '/itsm/ticket', '127.0.0.1', '内网IP', '{\"categoryId\":11,\"createBy\":\"admin\",\"creatorDeptId\":103,\"creatorId\":1,\"description\":\"3¥���Ľ��������ּ�Ъ�Զ���\",\"params\":{},\"priority\":1,\"source\":\"WEB\",\"status\":\"DRAFT\",\"ticketId\":1,\"ticketNo\":\"TK-20260516-0005\",\"title\":\"���Ľ������������\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-05-16 20:26:18', 57);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2026-05-16 20:20:29', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2026-05-16 20:20:29', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2026-05-16 20:20:29', '', NULL, '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-05-16 21:59:31', '2026-05-16 20:20:29', 'admin', '2026-05-16 20:20:29', '', NULL, '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-05-16 20:20:29', '2026-05-16 20:20:29', 'admin', '2026-05-16 20:20:29', '', NULL, '测试员');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);

-- ----------------------------
-- Table structure for wf_instance
-- ----------------------------
DROP TABLE IF EXISTS `wf_instance`;
CREATE TABLE `wf_instance`  (
  `instance_id` bigint NOT NULL AUTO_INCREMENT COMMENT '实例ID',
  `workflow_id` bigint NOT NULL COMMENT '流程ID',
  `business_id` bigint NOT NULL COMMENT '业务ID（工单ID）',
  `business_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'TICKET' COMMENT '业务类型',
  `current_node_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '当前节点标识',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'RUNNING' COMMENT '实例状态（RUNNING/COMPLETED/TERMINATED）',
  `start_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`instance_id`) USING BTREE,
  INDEX `idx_workflow_id`(`workflow_id` ASC) USING BTREE,
  INDEX `idx_business`(`business_id` ASC, `business_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程实例表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wf_instance
-- ----------------------------

-- ----------------------------
-- Table structure for wf_node
-- ----------------------------
DROP TABLE IF EXISTS `wf_node`;
CREATE TABLE `wf_node`  (
  `node_id` bigint NOT NULL AUTO_INCREMENT COMMENT '节点ID',
  `workflow_id` bigint NOT NULL COMMENT '流程ID',
  `node_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '节点标识',
  `node_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '节点名称',
  `node_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '节点类型（START/END/APPROVAL/ASSIGN/PROCESS/REVIEW）',
  `assignee_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分配类型（USER/ROLE/DEPT/INITIATOR）',
  `assignee_value` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分配值',
  `position_x` int NULL DEFAULT NULL COMMENT '设计器X坐标',
  `position_y` int NULL DEFAULT NULL COMMENT '设计器Y坐标',
  `order_num` int NOT NULL DEFAULT 0 COMMENT '排序号',
  PRIMARY KEY (`node_id`) USING BTREE,
  UNIQUE INDEX `uk_workflow_node_key`(`workflow_id` ASC, `node_key` ASC) USING BTREE,
  INDEX `idx_workflow_id`(`workflow_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程节点表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wf_node
-- ----------------------------
INSERT INTO `wf_node` VALUES (1, 1, 'DRAFT', '草稿', 'START', 'INITIATOR', NULL, 50, 200, 1);
INSERT INTO `wf_node` VALUES (2, 1, 'SUBMITTED', '已提交', 'APPROVAL', 'ROLE', 'admin', 200, 200, 2);
INSERT INTO `wf_node` VALUES (3, 1, 'APPROVED', '已审批', 'ASSIGN', 'ROLE', 'admin', 350, 200, 3);
INSERT INTO `wf_node` VALUES (4, 1, 'ASSIGNED', '已分配', 'ASSIGN', 'USER', NULL, 500, 200, 4);
INSERT INTO `wf_node` VALUES (5, 1, 'PROCESSING', '处理中', 'PROCESS', 'USER', NULL, 650, 200, 5);
INSERT INTO `wf_node` VALUES (6, 1, 'RESOLVED', '已解决', 'REVIEW', 'INITIATOR', NULL, 800, 200, 6);
INSERT INTO `wf_node` VALUES (7, 1, 'VERIFIED', '已验证', 'END', 'INITIATOR', NULL, 950, 200, 7);
INSERT INTO `wf_node` VALUES (8, 1, 'CLOSED', '已关闭', 'END', NULL, NULL, 1100, 200, 8);
INSERT INTO `wf_node` VALUES (9, 1, 'REJECTED', '已驳回', 'END', 'INITIATOR', NULL, 200, 350, 9);
INSERT INTO `wf_node` VALUES (10, 1, 'CANCELLED', '已取消', 'END', NULL, NULL, 500, 350, 10);

-- ----------------------------
-- Table structure for wf_task
-- ----------------------------
DROP TABLE IF EXISTS `wf_task`;
CREATE TABLE `wf_task`  (
  `task_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `instance_id` bigint NOT NULL COMMENT '实例ID',
  `workflow_id` bigint NOT NULL COMMENT '流程ID',
  `business_id` bigint NOT NULL COMMENT '业务ID（工单ID）',
  `node_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '节点标识',
  `node_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '节点名称',
  `assignee_id` bigint NOT NULL COMMENT '处理人ID',
  `assignee_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '处理人姓名',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行动作',
  `comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处理意见',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'PENDING' COMMENT '任务状态（PENDING/COMPLETED/CANCELLED）',
  `claim_time` datetime NULL DEFAULT NULL COMMENT '认领时间',
  `complete_time` datetime NULL DEFAULT NULL COMMENT '完成时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`task_id`) USING BTREE,
  INDEX `idx_instance_id`(`instance_id` ASC) USING BTREE,
  INDEX `idx_assignee`(`assignee_id` ASC, `status` ASC) USING BTREE,
  INDEX `idx_business`(`business_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程任务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wf_task
-- ----------------------------

-- ----------------------------
-- Table structure for wf_transition
-- ----------------------------
DROP TABLE IF EXISTS `wf_transition`;
CREATE TABLE `wf_transition`  (
  `transition_id` bigint NOT NULL AUTO_INCREMENT COMMENT '规则ID',
  `workflow_id` bigint NOT NULL COMMENT '流程ID',
  `from_node_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '源节点标识',
  `to_node_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '目标节点标识',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发动作',
  `transition_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '流转名称',
  `condition_expr` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '流转条件（SpEL表达式）',
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所需权限标识',
  `order_num` int NOT NULL DEFAULT 0 COMMENT '排序号',
  PRIMARY KEY (`transition_id`) USING BTREE,
  INDEX `idx_workflow_id`(`workflow_id` ASC) USING BTREE,
  INDEX `idx_from_node`(`workflow_id` ASC, `from_node_key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 115 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程流转规则表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wf_transition
-- ----------------------------
INSERT INTO `wf_transition` VALUES (16, 1, 'ASSIGNED', 'ASSIGNED', 'REASSIGN', '转派', '0', 'itsm:ticket:assign', 16);
INSERT INTO `wf_transition` VALUES (17, 1, 'PROCESSING', 'ASSIGNED', 'REASSIGN', '转派', '0', 'itsm:ticket:assign', 17);
INSERT INTO `wf_transition` VALUES (100, 1, 'DRAFT', 'SUBMITTED', 'SUBMIT', '提交工单', NULL, 'itsm:ticket:edit', 1);
INSERT INTO `wf_transition` VALUES (101, 1, 'SUBMITTED', 'APPROVED', 'APPROVE', '审批通过', NULL, 'itsm:ticket:approve', 2);
INSERT INTO `wf_transition` VALUES (102, 1, 'SUBMITTED', 'REJECTED', 'REJECT', '审批驳回', NULL, 'itsm:ticket:approve', 3);
INSERT INTO `wf_transition` VALUES (103, 1, 'REJECTED', 'DRAFT', 'REDRAFT', '重新编辑', NULL, 'itsm:ticket:edit', 4);
INSERT INTO `wf_transition` VALUES (104, 1, 'APPROVED', 'ASSIGNED', 'ASSIGN', '分配工单', NULL, 'itsm:ticket:assign', 5);
INSERT INTO `wf_transition` VALUES (105, 1, 'ASSIGNED', 'PROCESSING', 'START_PROCESS', '开始处理', NULL, 'itsm:ticket:edit', 6);
INSERT INTO `wf_transition` VALUES (106, 1, 'PROCESSING', 'RESOLVED', 'RESOLVE', '解决工单', NULL, 'itsm:ticket:edit', 7);
INSERT INTO `wf_transition` VALUES (107, 1, 'RESOLVED', 'VERIFIED', 'VERIFY', '验证通过', NULL, 'itsm:ticket:approve', 8);
INSERT INTO `wf_transition` VALUES (108, 1, 'RESOLVED', 'PROCESSING', 'REOPEN', '重新处理', NULL, 'itsm:ticket:approve', 9);
INSERT INTO `wf_transition` VALUES (109, 1, 'VERIFIED', 'CLOSED', 'CLOSE', '关闭工单', NULL, 'itsm:ticket:approve', 10);
INSERT INTO `wf_transition` VALUES (110, 1, 'DRAFT', 'CANCELLED', 'CANCEL', '取消工单', NULL, 'itsm:ticket:edit', 11);
INSERT INTO `wf_transition` VALUES (111, 1, 'SUBMITTED', 'CANCELLED', 'CANCEL', '取消工单', NULL, 'itsm:ticket:edit', 12);
INSERT INTO `wf_transition` VALUES (112, 1, 'APPROVED', 'CANCELLED', 'CANCEL', '取消工单', NULL, 'itsm:ticket:assign', 13);
INSERT INTO `wf_transition` VALUES (113, 1, 'ASSIGNED', 'CANCELLED', 'CANCEL', '取消工单', NULL, 'itsm:ticket:assign', 14);
INSERT INTO `wf_transition` VALUES (114, 1, 'PROCESSING', 'CANCELLED', 'CANCEL', '取消工单', NULL, 'itsm:ticket:edit', 15);

-- ----------------------------
-- Table structure for wf_workflow
-- ----------------------------
DROP TABLE IF EXISTS `wf_workflow`;
CREATE TABLE `wf_workflow`  (
  `workflow_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流程ID',
  `workflow_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '流程名称',
  `workflow_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '流程标识',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `version` int NOT NULL DEFAULT 1 COMMENT '版本号',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '状态（0启用 1停用）',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '是否默认流程（0否 1是）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`workflow_id`) USING BTREE,
  UNIQUE INDEX `uk_workflow_key`(`workflow_key` ASC, `version` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '流程定义表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wf_workflow
-- ----------------------------
INSERT INTO `wf_workflow` VALUES (1, 'IT工单标准流程', 'it_ticket_standard', 'IT运维工单标准处理流程：提交→审批→分配→处理→验证→关闭', 1, '0', '1', '0', 'admin', '2026-05-22 03:03:13', '', NULL, NULL);

SET FOREIGN_KEY_CHECKS = 1;
