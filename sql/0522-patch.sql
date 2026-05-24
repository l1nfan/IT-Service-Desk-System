-- =====================================================================
-- 0522-patch.sql — 补充0522-4.sql中缺失的表和字段
-- 说明：在0522-4.sql（当前数据库）基础上执行，用于补齐缺失结构
-- 执行顺序：本脚本需在0522-4.sql之后执行
-- 日期：2026-05-22
-- =====================================================================

-- -------------------------------------------------------------------
-- 1. 创建 it_ticket_log 工单操作日志表
--    来源：itsm_ticket.sql，记录工单的每个操作动作
--    注意：与 it_ticket_process_log（工单处理记录）是不同的表
-- -------------------------------------------------------------------
DROP TABLE IF EXISTS `it_ticket_log`;
CREATE TABLE `it_ticket_log`
(
    `log_id`        bigint(20)   NOT NULL AUTO_INCREMENT COMMENT '日志ID',
    `ticket_id`     bigint(20)   NOT NULL COMMENT '工单ID',
    `ticket_no`     varchar(20)           DEFAULT NULL COMMENT '工单编号',
    `action`        varchar(50)  NOT NULL COMMENT '操作类型（SUBMIT/APPROVE/REJECT/ASSIGN/START_PROCESS/RESOLVE/VERIFY/REOPEN/CLOSE/REDRAFT/CANCEL/CREATE/UPDATE/DELETE）',
    `action_name`   varchar(100) NOT NULL COMMENT '操作名称',
    `from_status`   varchar(20)           DEFAULT NULL COMMENT '原状态',
    `to_status`     varchar(20)           DEFAULT NULL COMMENT '目标状态',
    `operator_id`   bigint(20)   NOT NULL COMMENT '操作人ID',
    `operator_name` varchar(64)  NOT NULL COMMENT '操作人姓名',
    `comment`       varchar(1000)         DEFAULT NULL COMMENT '操作备注',
    `operate_time`  datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
    PRIMARY KEY (`log_id`),
    INDEX `idx_ticket_id` (`ticket_id`),
    INDEX `idx_action` (`action`),
    INDEX `idx_operate_time` (`operate_time`)
) ENGINE = InnoDB
  AUTO_INCREMENT = 1
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_general_ci COMMENT ='工单操作日志表';

-- -------------------------------------------------------------------
-- 2. 补充 it_ticket_attachment 缺失的字段
--    来源：itsm_ticket.sql 原始定义
--    说明：del_flag 为关键字段，代码中所有查询都依赖 del_flag = '0' 过滤
--    注意：该表用 upload_by/upload_time 替代 create_by/create_time，不继承 BaseEntity
-- -------------------------------------------------------------------
ALTER TABLE `it_ticket_attachment`
    ADD COLUMN `del_flag` char(1) NOT NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）' AFTER `upload_time`;

-- -------------------------------------------------------------------
-- 3. 补充 it_notification 缺失的字段
--    来源：itsm_menu_v3.sql L85-86（BUG-002 邮件重试功能修复）
--    说明：retry_count 用于限制最大重试次数，template_name 用于HTML模板重试
-- -------------------------------------------------------------------
ALTER TABLE `it_notification`
    ADD COLUMN `retry_count` int NOT NULL DEFAULT 0 COMMENT '重试次数' AFTER `create_time`,
    ADD COLUMN `template_name` varchar(100) DEFAULT NULL COMMENT '邮件模板名称' AFTER `retry_count`;